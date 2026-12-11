import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../shared/dynamic_fields/dynamic_field_input.dart';
import '../../shared/dynamic_fields/dynamic_fields_policy.dart';
import '../../shared/picked_image.dart';
import '../../shared/widgets/field_error_text.dart';
import '../profile/profile_screen.dart' show LegalSlugs;
import 'register_gateway.dart';
import 'register_policy.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _code = TextEditingController();

  final _values = <String, String>{};
  final _images = <String, PickedImage>{};
  bool _acceptedTerms = false;
  bool _obscure = true;

  bool _otpSent = false;
  bool _sendingOtp = false;
  Timer? _timer;
  int _secondsLeft = 0;

  bool _attempted = false;

  final _pinned = <String, String>{};
  String? _generalError;

  late final Map<String, TextEditingController> _controllers = {
    'name': _name,
    'phone': _phone,
    'password': _password,
    'password_confirm': _confirm,
    'otp_code': _code,
  };

  final _lastText = <String, String>{};

  final _anchors = <String, GlobalKey>{};
  GlobalKey _anchor(String field) => _anchors.putIfAbsent(field, GlobalKey.new);

  @override
  void initState() {
    super.initState();
    _controllers.forEach((field, controller) {
      controller.addListener(() {
        if (_lastText[field] == controller.text) return;
        _lastText[field] = controller.text;
        if (!mounted) return;
        setState(() {
          _pinned.remove(field);
          _generalError = null;
        });
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  List<RegistrationField> get _fields =>
      ref.read(registrationFieldsProvider(RegistrationScope.captain)).value ??
      const [];

  List<String> get _order => [
        ...RegisterPolicy.fixedFields,
        for (final field in _fields)
          if (field.type != RegistrationFieldType.image) field.key,
        for (final field in _fields)
          if (field.type == RegistrationFieldType.image) field.key,
        'terms',
      ];

  RegisterDraft get _draft => RegisterDraft(
        name: _name.text,
        phone: _phone.text,
        password: _password.text,
        confirmPassword: _confirm.text,
        otpSent: _otpSent,
        otpCode: _code.text,
        fields: _fields,
        values: Map.unmodifiable(_values),
        images: Map.unmodifiable(_images),
        acceptedTerms: _acceptedTerms,
      );

  Map<String, String> get _errors => {
        if (_attempted) ...RegisterPolicy.validate(_draft),
        ..._pinned,
      };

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

  Future<void> _sendOtp() async {
    final phoneError = RegisterPolicy.validate(_draft)['phone'];
    if (phoneError != null) {
      setState(() => _pinned['phone'] = phoneError);
      return;
    }

    setState(() {
      _sendingOtp = true;
      _pinned.remove('otp_code');
    });
    try {
      final challenge =
          await ref.read(registerGatewayProvider).sendOtp(_phone.text);
      if (!mounted) return;
      _code.clear();
      setState(() => _otpSent = true);
      _startCountdown(challenge.resendAfter);
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => _pinned['otp_code'] = ErrorView.messageFor(error));
      final retryAfter = error.retryAfter;
      if (retryAfter != null) _startCountdown(retryAfter.inSeconds);
    } finally {
      if (mounted) setState(() => _sendingOtp = false);
    }
  }

  void _changePhone() {
    _timer?.cancel();
    _code.clear();
    setState(() {
      _otpSent = false;
      _secondsLeft = 0;
      _pinned.remove('otp_code');
    });
  }

  void _setValue(String field, String value) {
    setState(() {
      _values[field] = value;
      _pinned.remove(field);
      _generalError = null;
    });
  }

  Future<void> _pick(String field, ImageSourceKind source) async {
    try {
      final picked = await ref.read(imagePickerProvider)(source);
      if (!mounted || picked == null) return;
      setState(() {
        _generalError = null;
        if (picked.sizeBytes > DynamicFieldsPolicy.maxImageBytes) {
          _images.remove(field);
          _pinned[field] = DynamicFieldsPolicy.imageTooLarge;
        } else {
          _images[field] = picked;
          _pinned.remove(field);
        }
      });
    } on PlatformException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(describePickerError(error, source))),
      );
    }
  }

  Future<void> _submit() async {
    setState(() {
      _attempted = true;
      _generalError = null;
    });
    final local = RegisterPolicy.validate(_draft);
    if (local.isNotEmpty) {
      _revealFirst(local.keys);
      return;
    }

    try {
      await ref.read(registerGatewayProvider).register(_draft);
      if (!mounted) return;
      context.go(Routes.accountStatus);
    } on ApiException catch (error) {
      if (!mounted) return;
      _onRegisterFailed(error);
    } on FileSystemException {
      if (!mounted) return;
      setState(() {
        _generalError = 'تعذّرت قراءة إحدى الصور — اخترها من جديد';
      });
    }
  }

  void _onRegisterFailed(ApiException error) {
    final fieldErrors = error.errors ?? const <String, List<String>>{};

    final phoneError = fieldErrors['phone'];
    if (phoneError != null &&
        phoneError.isNotEmpty &&
        phoneError.first.contains('مسجل')) {
      unawaited(_showAlreadyRegistered());
      return;
    }

    if (error.errorCode == ErrorCodes.invalidCode) {
      _code.clear();
      setState(() {
        _pinned['otp_code'] =
            'الرمز غير صحيح أو انتهت صلاحيته — أعد كتابته أو اطلب رمزاً جديداً';
      });
      _revealFirst(const ['otp_code']);
      return;
    }

    final order = _order;
    final mapped = <String, String>{
      for (final entry in fieldErrors.entries)
        if (entry.value.isNotEmpty && order.contains(entry.key))
          entry.key: entry.value.first,
    };
    if (mapped.isNotEmpty) {
      setState(() => _pinned.addAll(mapped));
      _revealFirst(mapped.keys);
      if (fieldErrors.keys.any((key) => !order.contains(key))) {
        ref.invalidate(registrationFieldsProvider(RegistrationScope.captain));
      }
      return;
    }

    if (fieldErrors.isNotEmpty) {
      ref.invalidate(registrationFieldsProvider(RegistrationScope.captain));
    }
    setState(() => _generalError = ErrorView.messageFor(error));
  }

  Future<void> _showAlreadyRegistered() async {
    final goLogin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('رقم مسجّل مسبقاً'),
        content: const Text(
          'رقم الهاتف هذا مسجّل ككابتن في النظام. '
          'سجّل الدخول بدل إنشاء حساب جديد.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(GarajiStrings.login),
          ),
        ],
      ),
    );
    if ((goLogin ?? false) && mounted) context.go(Routes.login);
  }

  void _revealFirst(Iterable<String> fields) {
    final set = fields.toSet();
    final first = _order.where(set.contains).firstOrNull;
    if (first == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _anchors[first]?.currentContext;
      if (target == null || !target.mounted) return;
      unawaited(
        Scrollable.ensureVisible(
          target,
          duration: const Duration(milliseconds: 300),
          alignment: 0.1,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final fieldsAsync =
        ref.watch(registrationFieldsProvider(RegistrationScope.captain));
    final fields = fieldsAsync.value;
    final errors = _errors;
    final muted = GarajiText.caption.copyWith(color: context.appMuted);

    return Scaffold(
      appBar: AppBar(title: const Text('انضم ككابتن')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(GarajiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'سجّل بياناتك وارفع مستنداتك، ويراجع فريق گراجي طلبك ثمّ '
                'يفعّل حسابك.',
                style: GarajiText.body2.copyWith(color: context.appMuted),
              ),
              const _SectionTitle('بياناتك'),
              _text(
                field: 'name',
                controller: _name,
                label: 'الاسم الكامل',
                errors: errors,
                maxLength: RegisterPolicy.maxName,
                capitalization: TextCapitalization.words,
                autofill: AutofillHints.name,
              ),
              KeyedSubtree(
                key: _anchor('phone'),
                child: PhoneField(
                  controller: _phone,
                  enabled: !_otpSent,
                  errorText: errors['phone'],
                ),
              ),
              const SizedBox(height: GarajiSpacing.sm),
              KeyedSubtree(
                key: _anchor('otp_code'),
                child: _otpBlock(errors['otp_code'], muted),
              ),
              const SizedBox(height: GarajiSpacing.md),
              _text(
                field: 'password',
                controller: _password,
                label: 'كلمة المرور',
                errors: errors,
                obscure: _obscure,
                maxLength: RegisterPolicy.maxPassword,
                helper: '${RegisterPolicy.minPassword} أحرف على الأقل — '
                    'تدخل بها كلّ يوم',
                suffix: IconButton(
                  tooltip: _obscure ? 'إظهار' : 'إخفاء',
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                ),
              ),
              _text(
                field: 'password_confirm',
                controller: _confirm,
                label: 'تأكيد كلمة المرور',
                errors: errors,
                obscure: _obscure,
                maxLength: RegisterPolicy.maxPassword,
              ),
              if (fields == null)
                _FieldsState(
                  loading: fieldsAsync.isLoading,
                  onRetry: () => ref.invalidate(
                    registrationFieldsProvider(RegistrationScope.captain),
                  ),
                )
              else
                ..._dynamicFields(fields, errors, muted),
              const SizedBox(height: GarajiSpacing.sm),
              KeyedSubtree(
                key: _anchor('terms'),
                child: _TermsRow(
                  accepted: _acceptedTerms,
                  onChanged: (value) => setState(() {
                    _acceptedTerms = value;
                    _generalError = null;
                  }),
                ),
              ),
              if (errors['terms'] case final message?) FieldErrorText(message),
              if (_generalError case final message?) ...[
                const SizedBox(height: GarajiSpacing.md),
                Text(
                  message,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: GarajiSpacing.lg),
              PrimaryButton(
                label: 'إرسال الطلب',
                icon: Icons.send_outlined,
                onPressed: fields == null ? null : _submit,
              ),
              const SizedBox(height: GarajiSpacing.sm),
              TextButton(
                onPressed: () => context.go(Routes.login),
                child: const Text('لديك حساب؟ سجّل الدخول'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _dynamicFields(
    List<RegistrationField> fields,
    Map<String, String> errors,
    TextStyle muted,
  ) {
    Widget input(RegistrationField field) => Padding(
          key: _anchor(field.key),
          padding: EdgeInsets.only(
            bottom: field.type == RegistrationFieldType.image
                ? GarajiSpacing.lg
                : GarajiSpacing.md,
          ),
          child: DynamicFieldInput(
            field: field,
            value: _values[field.key] ?? '',
            onChanged: (value) => _setValue(field.key, value),
            picked: _images[field.key],
            errorText: errors[field.key],
            onPick: (source) => _pick(field.key, source),
          ),
        );

    final texts =
        fields.where((f) => f.type != RegistrationFieldType.image).toList();
    final images =
        fields.where((f) => f.type == RegistrationFieldType.image).toList();
    return [
      for (final field in texts) input(field),
      if (images.isNotEmpty) ...[
        const _SectionTitle('المستندات'),
        Text(
          'صورٌ واضحة كاملة الأطراف، بلا انعكاس ضوء — يراجعها الفريق '
          'قبل تفعيل حسابك.',
          style: muted,
        ),
        const SizedBox(height: GarajiSpacing.md),
        for (final field in images) input(field),
      ],
    ];
  }

  Widget _otpBlock(String? error, TextStyle muted) {
    if (!_otpSent) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SecondaryButton(
            label: _sendingOtp ? 'جارٍ الإرسال…' : 'إرسال رمز التحقق',
            icon: Icons.sms_outlined,
            onPressed: _sendingOtp || _secondsLeft > 0
                ? null
                : () => unawaited(_sendOtp()),
          ),
          if (_secondsLeft > 0)
            Padding(
              padding: const EdgeInsets.only(top: GarajiSpacing.sm),
              child: Text(
                'يمكن الإرسال بعد $_secondsLeft ثانية',
                style: muted,
                textAlign: TextAlign.center,
              ),
            ),
          if (error != null) FieldErrorText(error),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'أرسلنا رمز التحقق إلى ${PhoneFormat.normalizeIraq(_phone.text)}',
          style: muted,
        ),
        const SizedBox(height: GarajiSpacing.sm),
        OtpField(
          controller: _code,
          length: RegisterPolicy.otpLength,
          onCompleted: (_) => FocusScope.of(context).unfocus(),
        ),
        if (error != null) FieldErrorText(error),
        const SizedBox(height: GarajiSpacing.sm),
        Row(
          children: [
            Expanded(
              child: _secondsLeft > 0
                  ? Text(
                      'إعادة الإرسال بعد $_secondsLeft ثانية',
                      style: muted,
                    )
                  : TextButton(
                      onPressed:
                          _sendingOtp ? null : () => unawaited(_sendOtp()),
                      child: const Text('إعادة إرسال الرمز'),
                    ),
            ),
            TextButton(
              onPressed: _changePhone,
              child: const Text('تغيير الرقم'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _text({
    required String field,
    required TextEditingController controller,
    required String label,
    required Map<String, String> errors,
    int? maxLength,
    bool obscure = false,
    String? helper,
    Widget? suffix,
    TextCapitalization capitalization = TextCapitalization.none,
    String? autofill,
  }) {
    return Padding(
      key: _anchor(field),
      padding: const EdgeInsets.only(bottom: GarajiSpacing.md),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        maxLength: maxLength,
        textCapitalization: capitalization,
        autofillHints: autofill == null ? null : [autofill],
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
          labelText: label,
          helperText: helper,
          errorText: errors[field],
          counterText: '',
          suffixIcon: suffix,
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(
          top: GarajiSpacing.xl,
          bottom: GarajiSpacing.md,
        ),
        child: Text(text, style: GarajiText.headline3),
      );
}

class _FieldsState extends StatelessWidget {
  const _FieldsState({required this.loading, required this.onRetry});

  final bool loading;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: GarajiSpacing.xl),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: GarajiSpacing.lg),
      child: Column(
        children: [
          const Text(
            'تعذّر تحميل بقيّة حقول التسجيل — تحقّق من الاتصال',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: GarajiSpacing.sm),
          SecondaryButton(
            label: 'إعادة المحاولة',
            icon: Icons.refresh,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

class _TermsRow extends StatelessWidget {
  const _TermsRow({required this.accepted, required this.onChanged});

  final bool accepted;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget link(String label, String slug) => InkWell(
          onTap: () async => context.push(Routes.legal(slug)),
          child: Text(
            label,
            style: GarajiText.body2.copyWith(
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
            ),
          ),
        );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: accepted,
          onChanged: (value) => onChanged(value ?? false),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: GarajiSpacing.sm + 2),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => onChanged(!accepted),
                  child: Text('أوافق على ', style: GarajiText.body2),
                ),
                link('الشروط والأحكام', LegalSlugs.terms),
                Text(' و', style: GarajiText.body2),
                link('سياسة الخصوصية', LegalSlugs.privacy),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
