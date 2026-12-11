class ErrorCodes {
  const ErrorCodes._();

  static const String accountDeleteBlocked = 'ACCOUNT_DELETE_BLOCKED';
  static const String accountPending = 'ACCOUNT_PENDING';
  static const String accountSuspended = 'ACCOUNT_SUSPENDED';
  static const String alreadyOnTrip = 'ALREADY_ON_TRIP';
  static const String alreadyRated = 'ALREADY_RATED';
  static const String alreadyTaken = 'ALREADY_TAKEN';
  static const String chatClosed = 'CHAT_CLOSED';
  static const String codeUsed = 'CODE_USED';
  static const String forbidden = 'FORBIDDEN';
  static const String geoUnavailable = 'GEO_UNAVAILABLE';
  static const String insufficientBalance = 'INSUFFICIENT_BALANCE';
  static const String invalidCode = 'INVALID_CODE';
  static const String invalidCredentials = 'INVALID_CREDENTIALS';
  static const String invalidTransition = 'INVALID_TRANSITION';
  static const String modeLocked = 'MODE_LOCKED';
  static const String notFound = 'NOT_FOUND';
  static const String noPriceForRoute = 'NO_PRICE_FOR_ROUTE';
  static const String offerExpired = 'OFFER_EXPIRED';
  static const String otpDeliveryFailed = 'OTP_DELIVERY_FAILED';
  static const String outsideServiceArea = 'OUTSIDE_SERVICE_AREA';
  static const String overlap = 'OVERLAP';
  static const String quoteExpired = 'QUOTE_EXPIRED';
  static const String rateLimited = 'RATE_LIMITED';
  static const String rideActiveExists = 'RIDE_ACTIVE_EXISTS';
  static const String rideNotCancellable = 'RIDE_NOT_CANCELLABLE';
  static const String sameGovernorate = 'SAME_GOVERNORATE';
  static const String seatsFull = 'SEATS_FULL';
  static const String serverError = 'SERVER_ERROR';
  static const String unauthenticated = 'UNAUTHENTICATED';
  static const String validation = 'VALIDATION';
  static const String vehicleNotApproved = 'VEHICLE_NOT_APPROVED';
  static const String vehicleServiceNotAllowed = 'VEHICLE_SERVICE_NOT_ALLOWED';
  static const String walletLocked = 'WALLET_LOCKED';

  static const Set<String> all = {
    'ACCOUNT_DELETE_BLOCKED',
    'ACCOUNT_PENDING',
    'ACCOUNT_SUSPENDED',
    'ALREADY_ON_TRIP',
    'ALREADY_RATED',
    'ALREADY_TAKEN',
    'CHAT_CLOSED',
    'CODE_USED',
    'FORBIDDEN',
    'GEO_UNAVAILABLE',
    'INSUFFICIENT_BALANCE',
    'INVALID_CODE',
    'INVALID_CREDENTIALS',
    'INVALID_TRANSITION',
    'MODE_LOCKED',
    'NOT_FOUND',
    'NO_PRICE_FOR_ROUTE',
    'OFFER_EXPIRED',
    'OTP_DELIVERY_FAILED',
    'OUTSIDE_SERVICE_AREA',
    'OVERLAP',
    'QUOTE_EXPIRED',
    'RATE_LIMITED',
    'RIDE_ACTIVE_EXISTS',
    'RIDE_NOT_CANCELLABLE',
    'SAME_GOVERNORATE',
    'SEATS_FULL',
    'SERVER_ERROR',
    'UNAUTHENTICATED',
    'VALIDATION',
    'VEHICLE_NOT_APPROVED',
    'VEHICLE_SERVICE_NOT_ALLOWED',
    'WALLET_LOCKED',
  };

  static const Map<String, int> httpStatus = {
    'ACCOUNT_DELETE_BLOCKED': 409,
    'ACCOUNT_PENDING': 403,
    'ACCOUNT_SUSPENDED': 403,
    'ALREADY_ON_TRIP': 409,
    'ALREADY_RATED': 409,
    'ALREADY_TAKEN': 409,
    'CHAT_CLOSED': 409,
    'CODE_USED': 409,
    'FORBIDDEN': 403,
    'GEO_UNAVAILABLE': 503,
    'INSUFFICIENT_BALANCE': 422,
    'INVALID_CODE': 422,
    'INVALID_CREDENTIALS': 401,
    'INVALID_TRANSITION': 409,
    'MODE_LOCKED': 409,
    'NOT_FOUND': 404,
    'NO_PRICE_FOR_ROUTE': 422,
    'OFFER_EXPIRED': 409,
    'OTP_DELIVERY_FAILED': 502,
    'OUTSIDE_SERVICE_AREA': 422,
    'OVERLAP': 409,
    'QUOTE_EXPIRED': 422,
    'RATE_LIMITED': 429,
    'RIDE_ACTIVE_EXISTS': 409,
    'RIDE_NOT_CANCELLABLE': 409,
    'SAME_GOVERNORATE': 422,
    'SEATS_FULL': 409,
    'SERVER_ERROR': 500,
    'UNAUTHENTICATED': 401,
    'VALIDATION': 400,
    'VEHICLE_NOT_APPROVED': 422,
    'VEHICLE_SERVICE_NOT_ALLOWED': 422,
    'WALLET_LOCKED': 403,
  };
}
