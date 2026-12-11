import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

class PagedListView<T> extends StatefulWidget {
  const PagedListView({
    required this.state,
    required this.itemBuilder,
    required this.onLoadMore,
    required this.onRefresh,
    required this.empty,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final PagedState<T> state;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final VoidCallback onLoadMore;
  final Future<void> Function() onRefresh;
  final Widget empty;
  final EdgeInsets padding;

  @override
  State<PagedListView<T>> createState() => _PagedListViewState<T>();
}

class _PagedListViewState<T> extends State<PagedListView<T>> {
  final _controller = ScrollController();

  static const double _threshold = 240;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_maybeLoadMore);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_maybeLoadMore)
      ..dispose();
    super.dispose();
  }

  void _maybeLoadMore() {
    if (!_controller.hasClients || !widget.state.canLoadMore) return;
    final position = _controller.position;
    if (position.pixels >= position.maxScrollExtent - _threshold) {
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;

    if (state.isEmpty) {
      return RefreshIndicator(
        onRefresh: widget.onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.6,
              child: widget.empty,
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: ListView.separated(
        controller: _controller,
        padding: widget.padding,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: state.length + 1,
        separatorBuilder: (_, index) =>
            index < state.length - 1 ? const Divider(height: 1) : const SizedBox.shrink(),
        itemBuilder: (context, index) {
          if (index < state.length) {
            return widget.itemBuilder(context, state.items[index]);
          }
          return _Footer(state: state, onLoadMore: widget.onLoadMore);
        },
      ),
    );
  }
}

class _Footer<T> extends StatelessWidget {
  const _Footer({required this.state, required this.onLoadMore});

  final PagedState<T> state;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    if (state.loadingMore) {
      return const Padding(
        padding: EdgeInsets.all(GarajiSpacing.xl),
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2.4),
          ),
        ),
      );
    }

    if (state.loadMoreError != null) {
      return Padding(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        child: Column(
          children: [
            Text(
              ErrorView.messageFor(state.loadMoreError!),
              style: GarajiText.body2.copyWith(color: context.appMuted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: GarajiSpacing.sm),
            TextButton(
              onPressed: onLoadMore,
              child: const Text(GarajiStrings.retry),
            ),
          ],
        ),
      );
    }

    if (state.hasMore) {
      return Padding(
        padding: const EdgeInsets.all(GarajiSpacing.md),
        child: Center(
          child: TextButton(
            onPressed: onLoadMore,
            child: const Text('تحميل المزيد'),
          ),
        ),
      );
    }

    return const SizedBox(height: GarajiSpacing.xxl);
  }
}
