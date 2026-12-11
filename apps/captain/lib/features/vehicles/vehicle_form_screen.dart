import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../shared/dynamic_fields/dynamic_field_input.dart';
import '../../shared/dynamic_fields/dynamic_fields_policy.dart';
import '../../shared/picked_image.dart';
import '../../shared/widgets/field_error_text.dart';
import 'vehicle_policy.dart';
import 'vehicles_provider.dart';

class VehicleFormScreen extends ConsumerStatefulWidget {
  const VehicleFormScreen({this.vehicleId, super.key});

  final int? vehicleId;

  @override
  ConsumerState<VehicleFormScreen> createState() => _VehicleFormScreenState();
}

class _VehicleFormScreenState extends ConsumerState<VehicleFormScreen> {
  final _brand = TextEditingController();
  final _model = TextEditingController();
  final _year = TextEditingController();
  final _color = TextEditingController();
  final _plate = TextEditingController();

  VehicleDraft _draft = const VehicleDraft();
  Vehicle? _original;
  bool _prefilled = false;

  bool _fieldsApplied = false;

  final _errors = <String, String>{};
  bool _attempted = false;
  bool _saving = false;

  bool get _editing => widget.vehicleId != null;

  late final Map<String, TextEditingController> _controllers = {
    'brand': _brand,
    'model': _model,
    'year': _year,
    'color': _color,
    'plate_number': _plate,
  };
  final _lastText = <String, String>{};

  @override
  void initState() {
    super.initState();
    for (final entry in _controllers.entries) {
      _lastText[entry.key] = entry.value.text;
      entry.value.addListener(() => _onTextChanged(entry.key));
    }
  }

  @override
  void dispose() {
    for (final controller in [_brand, _model, _year, _color, _plate]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged(String field) {
    final text = _controllers[field]!.text;
    if (_lastText[field] == text) return;
    _lastText[field] = text;

    setState(() {
      _draft = _draft.copyWith(
        brand: _brand.text,
        model: _model.text,
        year: () => int.tryParse(ArabicDigits.toWestern(_year.text)),
        color: _color.text,
        plate: _plate.text,
      );
      _errors.remove(field);
    });
  }

  void _prefill(Vehicle vehicle) {
    if (_prefilled) return;
    _prefilled = true;
    _original = vehicle;

    final draft = VehicleDraft.fromVehicle(vehicle, fields: _draft.fields);
    _draft = draft;
    final texts = {
      'brand': draft.brand,
      'model': draft.model,
      'year': vehicle.year?.toString() ?? '',
      'color': draft.color,
      'plate_number': draft.plate,
    };
    texts.forEach((field, text) {
      _lastText[field] = text;
      _controllers[field]!.text = text;
    });
  }

  void _applyFields(List<RegistrationField> fields) {
    if (_fieldsApplied) return;
    _fieldsApplied = true;
    _draft = _draft.copyWith(
      fields: fields,
      values: DynamicFieldsPolicy.initialValues(
        fields,
        _original?.fieldValues ?? const {},
      ),
    );
  }

  void _setValue(String field, String value) {
    setState(() {
      _draft = _draft.copyWith(values: {..._draft.values, field: value});
      _errors.remove(field);
    });
  }

  Map<String, String> get _localErrors =>
      VehiclePolicy.validate(_draft, creating: !_editing);

  Map<String, Object?> get _changed {
    final original = _original;
    return original == null ? const {} : VehiclePolicy.changedFields(original, _draft);
  }

  bool get _returnsToReview => _editing &&
      VehiclePolicy.returnsToReview(
        changed: _changed,
        imagesChanged: _draft.images.isNotEmpty,
      );

  bool get _canSubmit {
    if (!_fieldsApplied) return false;
    if (_localErrors.isNotEmpty) return false;
    if (!_editing) return true;
    return _changed.isNotEmpty || _draft.images.isNotEmpty;
  }

  String? _errorFor(String field) =>
      _errors[field] ?? (_attempted ? _localErrors[field] : null);

  @override
  Widget build(BuildContext context) {
    if (_editing) {
      final vehicles = ref.watch(vehiclesProvider);
      final vehicle = vehicles.value
          ?.where((v) => v.id == widget.vehicleId)
          .firstOrNull;
      if (vehicle == null) {
        return Scaffold(
          appBar: AppBar(title: const Text('تعديل المركبة')),
          body: vehicles.isLoading
              ? const Center(child: CircularProgressIndicator())
              : const EmptyState(
                  title: 'المركبة غير موجودة',
                  message: 'ربما حُذفت. اسحب قائمة المركبات للتحديث.',
                  icon: Icons.directions_car_outlined,
                ),
        );
      }
      _prefill(vehicle);
    }

    final fieldsAsync = ref.watch(registrationFieldsProvider(RegistrationScope.vehicle));
    final loadedFields = fieldsAsync.value;
    if (loadedFields != null) _applyFields(loadedFields);

    final types = ref
        .watch(appConfigProvider)
        .vehicleTypes
        .where((type) => type.isActive)
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: Text(_editing ? 'تعديل المركبة' : 'إضافة مركبة')),
      body: ListView(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        children: [
          if (_returnsToReview) const _ReviewWarning(),
          _Section('معلومات المركبة'),
          _text(_brand, 'الشركة المصنعة', 'مثال: تويوتا', 'brand',
              max: VehiclePolicy.maxBrand,),
          _text(_model, 'الطراز', 'مثال: كورولا', 'model',
              max: VehiclePolicy.maxModel,),
          _text(
            _year,
            'سنة الصنع',
            'مثال: 2020',
            'year',
            max: 4,
            keyboard: TextInputType.number,
            formatters: [_digitsOnly],
          ),
          _text(_color, 'اللون', 'مثال: أبيض', 'color',
              max: VehiclePolicy.maxColor,),
          _text(_plate, 'رقم اللوحة', 'مثال: بغداد 12345', 'plate_number',
              max: VehiclePolicy.maxPlate,),
          Padding(
            padding: const EdgeInsets.only(bottom: GarajiSpacing.md),
            child: DropdownButtonFormField<int>(
              initialValue: types.any((t) => t.id == _draft.vehicleTypeId)
                  ? _draft.vehicleTypeId
                  : null,
              decoration: InputDecoration(
                labelText: 'نوع المركبة',
                errorText: _errorFor('vehicle_type_id'),
              ),
              items: [
                for (final type in types)
                  DropdownMenuItem(
                    value: type.id,
                    child: Text('${type.nameAr} · ${type.seatsCount} مقاعد'),
                  ),
              ],
              onChanged: (value) => setState(() {
                _draft = _draft.copyWith(vehicleTypeId: () => value);
                _errors.clear();
              }),
            ),
          ),
          Text(
            'عدد المقاعد يُحدَّد من نوع المركبة.',
            style: GarajiText.caption.copyWith(color: context.appMuted),
          ),
          const SizedBox(height: GarajiSpacing.md),
          if (loadedFields == null)
            _FieldsState(
              loading: fieldsAsync.isLoading,
              onRetry: () => ref.invalidate(
                registrationFieldsProvider(RegistrationScope.vehicle),
              ),
            )
          else ...[
            for (final field in loadedFields)
              if (field.type != RegistrationFieldType.image) ...[
                _dynamicInput(field),
                const SizedBox(height: GarajiSpacing.md),
              ],
            const SizedBox(height: GarajiSpacing.sm),
            _Section('الصور والمستندات'),
            if (_errorFor('images') != null) FieldErrorText(_errorFor('images')!),
            for (final field in loadedFields)
              if (field.type == RegistrationFieldType.image) ...[
                _dynamicInput(field),
                const SizedBox(height: GarajiSpacing.lg),
              ],
          ],
          PrimaryButton(
            label: _editing ? 'حفظ التعديلات' : 'إرسال للمراجعة',
            icon: _editing ? Icons.save_outlined : Icons.send_outlined,
            loading: _saving,
            onPressed: _canSubmit ? _submit : _showWhyDisabled,
          ),
          const SizedBox(height: GarajiSpacing.xxl),
        ],
      ),
    );
  }

  Widget _text(
    TextEditingController controller,
    String label,
    String hint,
    String field, {
    required int max,
    TextInputType? keyboard,
    List<TextInputFormatter>? formatters,
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: GarajiSpacing.md),
        child: TextField(
          controller: controller,
          keyboardType: keyboard,
          inputFormatters: formatters,
          maxLength: max,
          textDirection:
              field == 'plate_number' || field == 'year' ? TextDirection.ltr : null,
          decoration: InputDecoration(
            labelText: label,
            hintText: hint.isEmpty ? null : hint,
            errorText: _errorFor(field),
            counterText: '',
          ),
        ),
      );

  Widget _dynamicInput(RegistrationField field) {
    final saved = (_original?.fieldValues[field.key] ?? '').trim();
    return DynamicFieldInput(
      field: _editing
          ? RegistrationField(
              key: field.key,
              label: field.label,
              type: field.type,
              hint: field.hint,
              options: field.options,
              maxLength: field.maxLength,
            )
          : field,
      value: _draft.values[field.key] ?? '',
      onChanged: (value) => _setValue(field.key, value),
      picked: _draft.images[field.key],
      currentUrl: _currentImage(field.key),
      errorText: _errorFor(field.key),
      clearable: saved.isEmpty,
      onPick: (source) => _pick(field.key, source),
      onClearImage: _draft.images[field.key] == null
          ? null
          : () => setState(() {
                final next = Map<String, PickedImage>.of(_draft.images)
                  ..remove(field.key);
                _draft = _draft.copyWith(images: next);
                _errors.clear();
              }),
    );
  }

  String? _currentImage(String field) {
    final vehicle = _original;
    if (vehicle == null) return null;
    final value = vehicle.fieldValues[field];
    if (value != null && value.isNotEmpty) return value;
    return switch (field) {
      'vehicle_image' => vehicle.vehicleImage,
      'registration_image_front' => vehicle.registrationImages.isNotEmpty
          ? vehicle.registrationImages.first
          : vehicle.registrationImage,
      'registration_image_back' => vehicle.registrationImages.length > 1
          ? vehicle.registrationImages[1]
          : null,
      'insurance_image' => vehicle.insuranceImage,
      _ => null,
    };
  }

  Future<void> _pick(String field, ImageSourceKind source) async {
    try {
      final picked = await ref.read(imagePickerProvider)(source);
      if (!mounted || picked == null) return;
      setState(() {
        final next = Map<String, PickedImage>.of(_draft.images)
          ..[field] = picked;
        _draft = _draft.copyWith(images: next);
        _errors.clear();
        final error = VehiclePolicy.validate(_draft, creating: !_editing)[field];
        if (error != null) {
          _errors[field] = error;
          next.remove(field);
          _draft = _draft.copyWith(images: next);
        }
      });
    } on PlatformException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(describePickerError(error, source))),
      );
    }
  }

  Future<void> _showWhyDisabled() async {
    setState(() => _attempted = true);
    final errors = _localErrors;
    if (errors.isEmpty && _editing) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(VehiclePolicy.nothingToUpdate)),
      );
    }
  }

  Future<void> _submit() async {
    setState(() => _attempted = true);

    if (_returnsToReview) {
      unawaited(
        _confirmReview().then((confirmed) {
          if (confirmed && mounted) unawaited(_save());
        }),
      );
      return;
    }

    await _save();
  }

  Future<bool> _confirmReview() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ستعود المركبة قيد المراجعة'),
        content: const Text(
          'تعديل اللوحة أو الشاسيه أو النوع أو الصور يُعيد فحص المركبة، '
          'وتنقطع عن الاتصال حتى يعتمدها الفريق.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('تراجع'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('حفظ وإعادة المراجعة'),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await _send();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _send() async {
    final notifier = ref.read(vehiclesProvider.notifier);
    final original = _original;
    final outcome = _editing && original != null
        ? await notifier.edit(original, _draft)
        : await notifier.create(_draft);
    if (!mounted) return;

    switch (outcome) {
      case VehicleSaved(:final returnedToReview):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              !_editing
                  ? 'تم إرسال المركبة للمراجعة'
                  : returnedToReview
                      ? 'تم التعديل، المركبة قيد المراجعة'
                      : 'تم الحفظ',
            ),
          ),
        );
        context.pop();
      case VehicleRejected(:final field, :final messageAr)
          when field != null && VehiclePolicy.isDisplayable(field, _draft.fields):
        setState(() => _errors[field] = messageAr);
      case VehicleRejected(:final messageAr):
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(messageAr)));
      case VehicleDeleted() || VehicleDefaultSet():
        break;
    }
  }
}

final _digitsOnly = TextInputFormatter.withFunction((oldValue, newValue) {
  final text =
      ArabicDigits.toWestern(newValue.text).replaceAll(RegExp('[^0-9]'), '');
  return TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
});

class _Section extends StatelessWidget {
  const _Section(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: GarajiSpacing.md),
      child: Text(
        title,
        style: GarajiText.headline3.copyWith(color: context.appText),
      ),
    );
  }
}

class _ReviewWarning extends StatelessWidget {
  const _ReviewWarning();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: GarajiSpacing.lg),
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.palette.warning.withValues(alpha: 0.12),
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.palette.warning),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: context.palette.warning),
          SizedBox(width: GarajiSpacing.sm),
          Expanded(
            child: Text(
              'هذا التعديل يُعيد المركبة «قيد المراجعة» ويقطع اتصالك حتى تُعتمد',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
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
            'تعذّر تحميل حقول المركبة — تحقّق من الاتصال',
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
