import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../features/account/account_status_screen.dart';
import '../features/account/captain_profile_provider.dart';
import '../features/auth/login_screen.dart';
import '../features/chat/chat_screen.dart';
import '../features/auth/register_screen.dart';
import '../features/documents/documents_screen.dart';
import '../features/landing/landing_screen.dart';
import '../features/legal/legal_screen.dart';
import '../features/history/trip_details_screen.dart';
import '../features/history/trips_history_screen.dart';
import '../features/home/home_screen.dart';
import '../features/more/more_screen.dart';
import '../features/offers/offer_route_screen.dart';
import '../features/profile/delete_account_screen.dart';
import '../features/profile/edit_profile_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/schedule/schedule_screen.dart';
import '../features/support/create_ticket_screen.dart';
import '../features/support/support_screen.dart';
import '../features/stats/stats_screen.dart';
import '../features/mail/mail_details_screen.dart';
import '../features/mail/mail_home_screen.dart';
import '../features/mail/mail_offer_screen.dart';
import '../features/notifications/notification_settings_screen.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/support/ticket_details_screen.dart';
import '../features/trip/trip_done_screen.dart';
import '../features/trip/trip_screen.dart';
import '../features/vehicles/vehicle_form_screen.dart';
import '../features/vehicles/vehicles_screen.dart';
import '../features/wallet/ledger_screen.dart';
import '../features/wallet/new_withdrawal_screen.dart';
import '../features/wallet/recharge_bank_screen.dart';
import '../features/wallet/recharge_code_screen.dart';
import '../features/wallet/recharge_requests_screen.dart';
import '../features/wallet/wallet_screen.dart';
import '../features/wallet/withdrawals_screen.dart';
import 'home_shell.dart';

class Routes {
  const Routes._();

  static const String splash = '/';
  static const String landing = '/landing';
  static const String login = '/login';
  static const String register = '/register';

  static const String accountStatus = '/account-status';
  static const String documents = '/documents';
  static const String vehicles = '/vehicles';
  static const String vehicleNew = '/vehicles/new';
  static String vehicleEdit(int vehicleId) => '/vehicles/$vehicleId/edit';
  static const String support = '/support';
  static const String supportTickets = '/support/tickets';
  static const String supportNewTicket = '/support/tickets/new';
  static String supportTicket(int ticketId) => '/support/tickets/$ticketId';

  static const String stats = '/stats';
  static const String notifications = '/notifications';
  static const String notificationSettings = '/notifications/settings';
  static const String mail = '/mail';
  static String mailDetails(int requestId) => '/mail/$requestId';

  static String mailOffer(int requestId) => '/mail-offer/$requestId';
  static const String profile = '/profile';
  static const String profileEdit = '/profile/edit';
  static const String profileDelete = '/profile/delete';

  static String legal(String slug) => '/legal/$slug';

  static String offer(int offerId) => '/offer/$offerId';
  static String trip(int tripId) => '/trip/$tripId';

  static const String tripDone = '/trip-done';
  static String chat(int tripId, int rideId) =>
      '/trip/$tripId/rides/$rideId/chat';

  static const String trips = '/trips';
  static String tripDetails(int tripId) => '/trips/$tripId';

  static const String home = '/home';
  static const String schedule = '/schedule';
  static const String wallet = '/wallet';
  static const String more = '/more';

  static const String walletLedger = '/wallet/ledger';
  static const String walletRechargeCode = '/wallet/recharge/code';
  static const String walletRechargeBank = '/wallet/recharge/bank';
  static const String walletRechargeRequests = '/wallet/recharge/requests';
  static const String walletWithdrawals = '/wallet/withdrawals';
  static const String walletNewWithdrawal = '/wallet/withdrawals/new';
}

RideStatus? _statusFrom(String? raw) {
  if (raw == null) return null;
  for (final status in RideStatus.values) {
    if (status.value == raw) return status;
  }
  return null;
}

bool _isPublic(String location) =>
    location == Routes.splash ||
    location == Routes.landing ||
    location.startsWith(Routes.login) ||
    location.startsWith(Routes.register) ||
    location.startsWith('/legal/');

bool _allowedWhileNotApproved(String location) =>
    location == Routes.accountStatus ||
    location.startsWith(Routes.documents) ||
    location.startsWith(Routes.vehicles) ||
    location.startsWith(Routes.support) ||
    location.startsWith(Routes.profile) ||
    location.startsWith(Routes.stats) ||
    location.startsWith(Routes.notifications);

final appRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authControllerProvider);

  GoRouter? router;
  ref.onDispose(() => router?.dispose());
  return router = GoRouter(
    initialLocation: Routes.home,
    refreshListenable: auth,
    redirect: (context, state) {
      final location = state.matchedLocation;

      final base = garajiRedirect(
        state: ref.read(authStateProvider),
        location: location,
        splashPath: Routes.splash,
        loginPath: Routes.landing,
        homePath: Routes.home,
        isPublic: _isPublic,
      );
      if (base != null) return base;

      if (ref.read(authStateProvider).isAuthenticated) {
        final gate = ref.read(captainGateProvider);
        if (gate != CaptainGate.approved &&
            !_allowedWhileNotApproved(location) &&
            !_isPublic(location)) {
          return Routes.accountStatus;
        }
        if (gate == CaptainGate.approved && location == Routes.accountStatus) {
          return Routes.home;
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: Routes.landing,
        builder: (context, state) => const LandingScreen(),
      ),
      GoRoute(
        path: Routes.accountStatus,
        builder: (context, state) => const AccountStatusScreen(),
      ),
      GoRoute(
        path: '/mail-offer/:requestId',
        builder: (context, state) => MailOfferRouteScreen(
          requestId: int.parse(state.pathParameters['requestId']!),
        ),
      ),
      GoRoute(
        path: '/offer/:offerId',
        builder: (context, state) => OfferRouteScreen(
          offerId: int.parse(state.pathParameters['offerId']!),
        ),
      ),
      GoRoute(
        path: Routes.tripDone,
        builder: (context, state) => const TripDoneScreen(),
      ),
      GoRoute(
        path: '/trip/:tripId',
        builder: (context, state) => TripScreen(
          tripId: int.parse(state.pathParameters['tripId']!),
        ),
        routes: [
          GoRoute(
            path: 'rides/:rideId/chat',
            builder: (context, state) => ChatScreen(
              rideId: int.parse(state.pathParameters['rideId']!),
              riderName: state.uri.queryParameters['name'],
              rideStatus: _statusFrom(state.uri.queryParameters['status']),
            ),
          ),
        ],
      ),
      GoRoute(
        path: Routes.stats,
        builder: (context, state) => const StatsScreen(),
      ),
      GoRoute(
        path: Routes.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: Routes.notificationSettings,
        builder: (context, state) => const NotificationSettingsScreen(),
      ),
      GoRoute(
        path: Routes.mail,
        builder: (context, state) => const MailHomeScreen(),
      ),
      GoRoute(
        path: '/mail/:requestId',
        builder: (context, state) => MailDetailsScreen(
          requestId: int.parse(state.pathParameters['requestId']!),
        ),
      ),
      GoRoute(
        path: Routes.trips,
        builder: (context, state) => const TripsHistoryScreen(),
      ),
      GoRoute(
        path: '/trips/:tripId',
        builder: (context, state) => TripDetailsScreen(
          tripId: int.parse(state.pathParameters['tripId']!),
        ),
      ),
      GoRoute(
        path: Routes.documents,
        builder: (context, state) => const DocumentsScreen(),
      ),
      GoRoute(
        path: Routes.vehicles,
        builder: (context, state) => const VehiclesScreen(),
      ),
      GoRoute(
        path: Routes.vehicleNew,
        builder: (context, state) => const VehicleFormScreen(),
      ),
      GoRoute(
        path: '/vehicles/:vehicleId/edit',
        builder: (context, state) => VehicleFormScreen(
          vehicleId: int.parse(state.pathParameters['vehicleId']!),
        ),
      ),
      GoRoute(
        path: Routes.support,
        builder: (context, state) => const SupportScreen(),
      ),
      GoRoute(
        path: Routes.supportTickets,
        builder: (context, state) => const SupportScreen(),
      ),
      GoRoute(
        path: Routes.supportNewTicket,
        builder: (context, state) => const CreateTicketScreen(),
      ),
      GoRoute(
        path: '/support/tickets/:ticketId',
        builder: (context, state) => TicketDetailsScreen(
          ticketId: int.parse(state.pathParameters['ticketId']!),
        ),
      ),
      GoRoute(
        path: Routes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: Routes.profileEdit,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: Routes.profileDelete,
        builder: (context, state) => const DeleteAccountScreen(),
      ),
      GoRoute(
        path: '/legal/:slug',
        builder: (context, state) =>
            LegalScreen(slug: state.pathParameters['slug']!),
      ),
      GoRoute(
        path: Routes.walletLedger,
        builder: (context, state) => const LedgerScreen(),
      ),
      GoRoute(
        path: Routes.walletRechargeCode,
        builder: (context, state) => const RechargeCodeScreen(),
      ),
      GoRoute(
        path: Routes.walletRechargeBank,
        builder: (context, state) => const RechargeBankScreen(),
      ),
      GoRoute(
        path: Routes.walletRechargeRequests,
        builder: (context, state) => const RechargeRequestsScreen(),
      ),
      GoRoute(
        path: Routes.walletWithdrawals,
        builder: (context, state) => const WithdrawalsScreen(),
      ),
      GoRoute(
        path: Routes.walletNewWithdrawal,
        builder: (context, state) => const NewWithdrawalScreen(),
      ),
      GoRoute(
        path: Routes.login,
        builder: (context, state) => LoginScreen(
          redirectTo: state.uri.queryParameters['redirect'],
        ),
      ),
      GoRoute(
        path: Routes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            HomeShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.schedule,
                builder: (context, state) => const ScheduleScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.wallet,
                builder: (context, state) => const WalletScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.more,
                builder: (context, state) => const MoreScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
