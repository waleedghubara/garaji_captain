import '../models/config/config.dart';

sealed class BootstrapState {
  const BootstrapState();

  const factory BootstrapState.loading() = BootstrapLoading;

  const factory BootstrapState.forceUpdate(AppVersionInfo info) =
      BootstrapForceUpdate;

  const factory BootstrapState.ready({
    required AppConfig config,
    AppVersionInfo? softUpdate,
  }) = BootstrapReady;

  const factory BootstrapState.failed(Object error) = BootstrapFailed;
}

class BootstrapLoading extends BootstrapState {
  const BootstrapLoading();
}

class BootstrapForceUpdate extends BootstrapState {
  const BootstrapForceUpdate(this.info);
  final AppVersionInfo info;
}

class BootstrapReady extends BootstrapState {
  const BootstrapReady({required this.config, this.softUpdate});
  final AppConfig config;

  final AppVersionInfo? softUpdate;
}

class BootstrapFailed extends BootstrapState {
  const BootstrapFailed(this.error);
  final Object error;
}
