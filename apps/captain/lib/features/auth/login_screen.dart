import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({this.redirectTo, super.key});

  final String? redirectTo;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  void _onSignedIn() {
    context.go(widget.redirectTo ?? Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: SafeArea(child: _OtpTab(onSignedIn: _onSignedIn)),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        child: SecondaryButton(
          label: 'انضم ككابتن',
          onPressed: () async => context.push(Routes.register),
        ),
      ),
    );
  }
}

class _OtpTab extends ConsumerStatefulWidget {
  const _OtpTab({required this.onSignedIn});

  final VoidCallback onSignedIn;

  @override
  ConsumerState<_OtpTab> createState() => _OtpTabState();
}

class _OtpTabState extends ConsumerState<_OtpTab> {
  final _phone = TextEditingController();
  final _code = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  Timer? _timer;
  int _secondsLeft = 0;
  bool _sent = false;
  String? _error;

  @override
  void dispose() {
    _timer?.cancel();
    _phone.dispose();
    _code.dispose();
    super.dispose();
  }

  void _startCountdown(int seconds) {
    _timer?.cancel();
    setState(() => _secondsLeft = seconds);
    if (seconds <= 0) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return timer.cancel();
      setState(() => _secondsLeft -= 1);
      if (_secondsLeft <= 0) timer.cancel();
    });
  }

  Future<void> _send() async {
    setState(() => _error = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    try {
      final challenge = await ref.read(authApiProvider).sendOtp(
            phone: PhoneFormat.normalizeIraq(_phone.text),
            userType: UserType.captain.value,
          );
      if (!mounted) return;
      setState(() => _sent = true);
      _startCountdown(challenge.resendAfter);
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => _error = ErrorView.messageFor(error));
      final retryAfter = error.retryAfter;
      if (retryAfter != null) _startCountdown(retryAfter.inSeconds);
    }
  }

  Future<void> _verify(String code) async {
    setState(() => _error = null);
    try {
      await ref.read(authControllerProvider).verifyOtp(
            phone: PhoneFormat.normalizeIraq(_phone.text),
            otpCode: code,
            userType: UserType.captain,
          );
      if (!mounted) return;
      widget.onSignedIn();
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = ErrorView.messageFor(error);
        _code.clear();
      });
      final retryAfter = error.retryAfter;
      if (retryAfter != null) _startCountdown(retryAfter.inSeconds);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: GarajiSpacing.lg),
            PhoneField(controller: _phone, enabled: !_sent),
            const SizedBox(height: GarajiSpacing.lg),
            if (!_sent)
              PrimaryButton(label: 'إرسال الرمز', onPressed: _send)
            else ...[
              OtpField(controller: _code, onCompleted: _verify),
              const SizedBox(height: GarajiSpacing.lg),
              if (_secondsLeft > 0)
                Text(
                  'يمكن إعادة الإرسال بعد $_secondsLeft ثانية',
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                )
              else
                SecondaryButton(label: 'إعادة إرسال الرمز', onPressed: _send),
            ],
            if (_error != null) ...[
              const SizedBox(height: GarajiSpacing.md),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
