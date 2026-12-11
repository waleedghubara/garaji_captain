import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';

part 'content.freezed.dart';
part 'content.g.dart';

@freezed
abstract class Banner with _$Banner {
  const factory Banner({
    @IntFromJson() required int id,
    String? title,
    required String imageUrl,
    String? linkUrl,
    @IntFromJson() @Default(0) int displayOrder,
  }) = _Banner;

  factory Banner.fromJson(Map<String, dynamic> json) => _$BannerFromJson(json);
}

@freezed
abstract class ContentPage with _$ContentPage {
  const factory ContentPage({
    required String slug,
    required String title,
    @Default('') String contentHtml,
  }) = _ContentPage;

  factory ContentPage.fromJson(Map<String, dynamic> json) =>
      _$ContentPageFromJson(json);
}

@freezed
abstract class CancellationReason with _$CancellationReason {
  const factory CancellationReason({
    @IntFromJson() required int id,
    required String textAr,
    @JsonKey(name: 'for') @Default('') String audience,
  }) = _CancellationReason;

  factory CancellationReason.fromJson(Map<String, dynamic> json) =>
      _$CancellationReasonFromJson(json);
}

@freezed
abstract class SupportSettings with _$SupportSettings {
  const factory SupportSettings({
    String? supportPhone,
    String? supportWhatsapp,
    String? supportEmail,
  }) = _SupportSettings;

  factory SupportSettings.fromJson(Map<String, dynamic> json) =>
      _$SupportSettingsFromJson(json);
}
