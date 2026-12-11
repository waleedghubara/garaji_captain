import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../shared/picked_image.dart';
import '../../shared/widgets/field_error_text.dart';
import '../account/captain_profile_provider.dart';
import 'profile_policy.dart';
import 'profile_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  PickedImage? _image;
  final _errors = <String, String>{};
  bool _attempted = false;
  bool _prefilled = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _name.addListener(() => setState(() => _errors.remove('name')));
    _email.addListener(() => setState(() => _errors.remove('email')));
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  Map<String, String> get _localErrors => ProfilePolicy.validate(
        name: _name.text,
        email: _email.text,
        image: _image,
      );

  String? _errorFor(String field) =>
      _errors[field] ?? (_attempted ? _localErrors[field] : null);

  @override
  Widget build(BuildContext context) {
    final captain = ref.watch(captainProfileProvider);
    if (captain == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('تعديل الملف الشخصي')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (!_prefilled) {
      _prefilled = true;
      _name.text = captain.name;
      _email.text = captain.email ?? '';
    }

    final changes = ProfilePolicy.changes(
      original: captain,
      name: _name.text,
      email: _email.text,
      image: _image,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('تعديل الملف الشخصي')),
      body: ListView(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        children: [
          Center(
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                _image != null
                    ? CircleAvatar(
                        radius: 48,
                        backgroundImage: FileImage(File(_image!.path)),
                      )
                    : AvatarImage(
                        url: captain.profileImage,
                        name: captain.name,
                        size: 96,
                      ),
                Material(
                  color: Theme.of(context).colorScheme.primary,
                  shape: const CircleBorder(),
                  child: IconButton(
                    tooltip: 'تغيير الصورة',
                    icon: const Icon(Icons.photo_camera_outlined, size: 18),
                    color: Theme.of(context).colorScheme.onPrimary,
                    onPressed: _pickImage,
                  ),
                ),
              ],
            ),
          ),
          if (_errorFor('profile_image') != null)
            Center(child: FieldErrorText(_errorFor('profile_image')!)),
          const SizedBox(height: GarajiSpacing.xl),
          TextField(
            controller: _name,
            maxLength: ProfilePolicy.maxName,
            decoration: InputDecoration(
              labelText: 'الاسم',
              errorText: _errorFor('name'),
              counterText: '',
            ),
          ),
          const SizedBox(height: GarajiSpacing.md),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            textDirection: TextDirection.ltr,
            maxLength: ProfilePolicy.maxEmail,
            decoration: InputDecoration(
              labelText: 'البريد الإلكتروني (اختياري)',
              errorText: _errorFor('email'),
              counterText: '',
            ),
          ),
          const SizedBox(height: GarajiSpacing.md),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.phone_outlined),
            title: const Text('رقم الهاتف'),
            subtitle: Text(
              PhoneFormat.pretty(captain.phone),
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.right,
            ),
            trailing: Text(
              'لا يُعدَّل',
              style: GarajiText.caption.copyWith(color: context.appMuted),
            ),
          ),
          const SizedBox(height: GarajiSpacing.xl),
          PrimaryButton(
            label: GarajiStrings.save,
            icon: Icons.save_outlined,
            loading: _saving,
            onPressed: changes.isEmpty ? _nothingToSave : () => _save(changes),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    final source = await showModalBottomSheet<ImageSourceKind>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('من المعرض'),
              onTap: () => Navigator.of(context).pop(ImageSourceKind.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('الكاميرا'),
              onTap: () => Navigator.of(context).pop(ImageSourceKind.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;

    try {
      final picked = await ref.read(imagePickerProvider)(source);
      if (!mounted || picked == null) return;
      setState(() {
        _errors.remove('profile_image');
        final error = ProfilePolicy.validate(
          name: _name.text,
          email: _email.text,
          image: picked,
        )['profile_image'];
        if (error == null) {
          _image = picked;
        } else {
          _errors['profile_image'] = error;
        }
      });
    } on PlatformException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(describePickerError(error, source))),
      );
    }
  }

  Future<void> _nothingToSave() async {
    setState(() => _attempted = true);
    if (_localErrors.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا يوجد ما يُحفَظ')),
      );
    }
  }

  Future<void> _save(ProfileChanges changes) async {
    setState(() => _attempted = true);
    if (_localErrors.isNotEmpty) return;

    setState(() => _saving = true);
    try {
      await ref.read(profileSaverProvider)(changes);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('تم الحفظ')));
      context.pop();
    } on ApiException catch (error) {
      if (!mounted) return;
      final field = ProfilePolicy.fieldOf(error);
      if (field != null) {
        setState(() => _errors[field] = error.fieldError(
              field == 'profile_image' ? 'file' : field,
            ) ?? error.messageAr,);
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ErrorView.messageFor(error))));
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(ErrorView.messageFor(error))));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
