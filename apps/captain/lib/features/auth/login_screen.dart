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

class _LoginScreenState extends ConsumerState<LoginScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  void _onSignedIn() {
    context.go(widget.redirectTo ?? Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الدخول'),
        bottom: TabBar(
          controller: _tabs,
          tabs: const [Tab(text: 'كلمة المرور'), Tab(text: 'رمز التحقّق')],
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabs,
          children: [
            _PasswordTab(onSignedIn: _onSignedIn),
            _OtpTab(onSignedIn: _onSignedIn),
          ],
        ),
      ),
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

class _PasswordTab extends ConsumerStatefulWidget {
  const _PasswordTab({required this.onSignedIn});

  final VoidCallback onSignedIn;

  @override
  ConsumerState<_PasswordTab> createState() => _PasswordTabState();
}

class _PasswordTabState extends ConsumerState<_PasswordTab> {
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscure = true;
  String? _error;

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    try {
      await ref.read(authControllerProvider).captainLogin(
            phone: PhoneFormat.normalizeIraq(_phone.text),
            password: _password.text,
          );
      if (!mounted) return;
      widget.onSignedIn();
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => _error = ErrorView.messageFor(error));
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
            PhoneField(controller: _phone),
            const SizedBox(height: GarajiSpacing.md),
            TextFormField(
              controller: _password,
              obscureText: _obscure,
              decoration: InputDecoration(
                labelText: 'كلمة المرور',
                suffixIcon: IconButton(
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                ),
              ),
              validator: (value) =>
                  Validators.minLength(value, 6, label: 'كلمة المرور'),
              onFieldSubmitted: (_) => _submit(),
            ),
            if (_error != null) ...[
              const SizedBox(height: GarajiSpacing.md),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: GarajiSpacing.lg),
            PrimaryButton(label: GarajiStrings.login, onPressed: _submit),
          ],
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
