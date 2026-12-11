import 'package:flutter/widgets.dart';

class ImagesKeepAlive extends StatefulWidget {
  const ImagesKeepAlive({required this.images, required this.child, super.key});

  final List<ImageProvider> images;
  final Widget child;

  @override
  State<ImagesKeepAlive> createState() => _ImagesKeepAliveState();
}

class _ImagesKeepAliveState extends State<ImagesKeepAlive> {
  final List<ImageStream> _streams = [];
  late final ImageStreamListener _listener = ImageStreamListener((_, _) {}, onError: (_, _) {});

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_streams.isNotEmpty) return;
    final configuration = createLocalImageConfiguration(context);
    for (final image in widget.images) {
      _streams.add(image.resolve(configuration)..addListener(_listener));
    }
  }

  @override
  void dispose() {
    for (final stream in _streams) {
      stream.removeListener(_listener);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
