import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/strings/common.dart';
import '../models/config/config.dart';
import '../theme/garaji_text.dart';
import '../theme/garaji_theme.dart';
import '../widgets/buttons.dart';

class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({
    required this.info,
    this.onSkip,
    super.key,
  });

  final AppVersionInfo info;

  final VoidCallback? onSkip;

  bool get _forced => info.isForceUpdate;

  Future<void> _open() async {
    final target = info.latest?.storeUrl ?? info.latest?.downloadUrl;
    if (target == null || target.isEmpty) return;
    await launchUrl(Uri.parse(target), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final latest = info.latest;
    return PopScope(
      canPop: !_forced,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(GarajiSpacing.xxl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.system_update_rounded,
                  size: 72,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: GarajiSpacing.xl),
                Text(
                  GarajiStrings.updateRequired,
                  style: GarajiText.headline1.copyWith(color: context.appText),
                ),
                if (latest != null) ...[
                  const SizedBox(height: GarajiSpacing.sm),
                  Text(
                    'الإصدار ${latest.versionName}',
                    style: GarajiText.body2.copyWith(color: context.appMuted),
                  ),
                  if ((latest.releaseNotesAr ?? '').isNotEmpty) ...[
                    const SizedBox(height: GarajiSpacing.lg),
                    Text(
                      latest.releaseNotesAr!,
                      textAlign: TextAlign.center,
                      style:
                          GarajiText.body1.copyWith(color: context.appMuted),
                    ),
                  ],
                ],
                const SizedBox(height: GarajiSpacing.xxxl),
                PrimaryButton(
                  label: GarajiStrings.updateNow,
                  onPressed: _open,
                ),
                if (!_forced && onSkip != null) ...[
                  const SizedBox(height: GarajiSpacing.md),
                  TextButton(
                    onPressed: onSkip,
                    child: const Text(GarajiStrings.updateLater),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
