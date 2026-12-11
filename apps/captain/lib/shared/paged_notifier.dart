import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

abstract class PagedNotifier<T> extends AsyncNotifier<PagedState<T>> {
  Future<Paginated<T>> fetch(int page);

  Object keyOf(T item);

  @override
  Future<PagedState<T>> build() async => PagedState.first(await fetch(1));

  Future<String?> refresh() async {
    final previous = state.value;
    try {
      final first = await fetch(1);
      if (!ref.mounted) return null;
      state = AsyncValue.data(PagedState.first(first));
      return null;
    } catch (error, stack) {
      if (!ref.mounted) return null;
      if (previous == null) state = AsyncValue.error(error, stack);
      return ErrorView.messageFor(error);
    }
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.canLoadMore) return;

    state = AsyncValue.data(current.withLoadingMore());
    try {
      final next = await fetch(current.nextPage);
      if (!ref.mounted) return;
      state = AsyncValue.data(
        (state.value ?? current).append(next, keyOf: keyOf),
      );
    } catch (error) {
      if (!ref.mounted) return;
      state = AsyncValue.data(
        (state.value ?? current).withLoadMoreError(error),
      );
    }
  }
}
