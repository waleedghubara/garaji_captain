// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content.dart';

_Banner _$BannerFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Banner',
  json,
  ($checkedConvert) {
    final val = _Banner(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      title: $checkedConvert('title', (v) => v as String?),
      imageUrl: $checkedConvert('image_url', (v) => v as String),
      linkUrl: $checkedConvert('link_url', (v) => v as String?),
      displayOrder: $checkedConvert(
        'display_order',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'imageUrl': 'image_url',
    'linkUrl': 'link_url',
    'displayOrder': 'display_order',
  },
);

Map<String, dynamic> _$BannerToJson(_Banner instance) => <String, dynamic>{
  'id': const IntFromJson().toJson(instance.id),
  'title': instance.title,
  'image_url': instance.imageUrl,
  'link_url': instance.linkUrl,
  'display_order': const IntFromJson().toJson(instance.displayOrder),
};

_ContentPage _$ContentPageFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ContentPage', json, ($checkedConvert) {
      final val = _ContentPage(
        slug: $checkedConvert('slug', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        contentHtml: $checkedConvert('content_html', (v) => v as String? ?? ''),
      );
      return val;
    }, fieldKeyMap: const {'contentHtml': 'content_html'});

Map<String, dynamic> _$ContentPageToJson(_ContentPage instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'title': instance.title,
      'content_html': instance.contentHtml,
    };

_CancellationReason _$CancellationReasonFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CancellationReason', json, ($checkedConvert) {
      final val = _CancellationReason(
        id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
        textAr: $checkedConvert('text_ar', (v) => v as String),
        audience: $checkedConvert('for', (v) => v as String? ?? ''),
      );
      return val;
    }, fieldKeyMap: const {'textAr': 'text_ar', 'audience': 'for'});

Map<String, dynamic> _$CancellationReasonToJson(_CancellationReason instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'text_ar': instance.textAr,
      'for': instance.audience,
    };

_SupportSettings _$SupportSettingsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_SupportSettings',
      json,
      ($checkedConvert) {
        final val = _SupportSettings(
          supportPhone: $checkedConvert('support_phone', (v) => v as String?),
          supportWhatsapp: $checkedConvert(
            'support_whatsapp',
            (v) => v as String?,
          ),
          supportEmail: $checkedConvert('support_email', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'supportPhone': 'support_phone',
        'supportWhatsapp': 'support_whatsapp',
        'supportEmail': 'support_email',
      },
    );

Map<String, dynamic> _$SupportSettingsToJson(_SupportSettings instance) =>
    <String, dynamic>{
      'support_phone': instance.supportPhone,
      'support_whatsapp': instance.supportWhatsapp,
      'support_email': instance.supportEmail,
    };
