import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../l10n/formats/money.dart';
import '../l10n/strings/status_labels.dart';
import '../models/enums/enums.dart';
import '../theme/garaji_text.dart';
import '../theme/garaji_theme.dart';

class PriceTag extends StatelessWidget {
  const PriceTag({
    required this.amount,
    this.compact = false,
    this.style,
    this.color,
    super.key,
  });

  final num amount;
  final bool compact;
  final TextStyle? style;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final text = compact ? Money.compact(amount) : Money.iqd(amount);
    return Text(
      text,
      textDirection: TextDirection.rtl,
      style: (style ?? GarajiText.number)
          .copyWith(color: color ?? context.appText),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip({required this.label, required this.color, this.icon,
      super.key,});

  factory StatusChip.ride(RideStatus status, {bool forCaptain = false}) =>
      StatusChip(
        label: forCaptain
            ? StatusLabels.rideForCaptain(status)
            : StatusLabels.rideForRider(status),
        color: StatusLabels.rideColor(status),
      );

  factory StatusChip.approval(ApprovalStatus status) => StatusChip(
        label: StatusLabels.approval(status),
        color: StatusLabels.approvalColor(status),
      );

  factory StatusChip.request(RequestStatus status) => StatusChip(
        label: StatusLabels.request(status),
        color: StatusLabels.requestColor(status),
      );

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.md,
        vertical: GarajiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(GarajiRadii.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: GarajiSpacing.xs),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GarajiText.caption
                  .copyWith(color: color, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class AvatarImage extends StatelessWidget {
  const AvatarImage({this.url, this.size = 48, this.name, super.key});

  final String? url;
  final double size;
  final String? name;

  @override
  Widget build(BuildContext context) {
    final initials = (name ?? '').trim().isEmpty
        ? '؟'
        : (name ?? '').trim().characters.first;
    final placeholder = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: context.appSurfaceAlt,
      child: Text(
        initials,
        style: GarajiText.headline3.copyWith(color: context.appMuted),
      ),
    );

    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: (url == null || url!.isEmpty)
            ? placeholder
            : CachedNetworkImage(
                imageUrl: url!,
                fit: BoxFit.cover,
                placeholder: (_, _) => placeholder,
                errorWidget: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}

class StarRating extends StatelessWidget {
  const StarRating({
    required this.value,
    this.onChanged,
    this.size = 20,
    super.key,
  });

  final double value;
  final ValueChanged<int>? onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final filled = index < value.round();
        final star = Icon(
          filled ? Icons.star_rounded : Icons.star_outline_rounded,
          size: size,
          color: filled ? color : context.appMuted,
        );
        if (onChanged == null) return star;
        return GestureDetector(
          onTap: () => onChanged!(index + 1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: star,
          ),
        );
      }),
    );
  }
}

class BottomSheetScaffold extends StatelessWidget {
  const BottomSheetScaffold({
    required this.child,
    this.title,
    this.actions,
    super.key,
  });

  final Widget child;
  final String? title;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: GarajiSpacing.sm),
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: context.appBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            if (title != null) ...[
              const SizedBox(height: GarajiSpacing.lg),
              Text(title!, style: GarajiText.headline3
                  .copyWith(color: context.appText),),
            ],
            const SizedBox(height: GarajiSpacing.lg),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: GarajiSpacing.lg,
                ),
                child: child,
              ),
            ),
            if (actions != null) ...[
              const SizedBox(height: GarajiSpacing.lg),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: GarajiSpacing.lg),
                child: Row(
                  children: [
                    for (final action in actions!)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: GarajiSpacing.xs,
                          ),
                          child: action,
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: GarajiSpacing.lg),
          ],
        ),
      ),
    );
  }
}
