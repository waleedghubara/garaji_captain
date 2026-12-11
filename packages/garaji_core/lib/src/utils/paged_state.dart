import '../api/api_envelope.dart';

class PagedState<T> {
  const PagedState({
    required this.items,
    required this.page,
    this.loadingMore = false,
    this.loadMoreError,
  });

  PagedState.first(Paginated<T> first)
      : items = List.unmodifiable(first.items),
        page = first.page,
        loadingMore = false,
        loadMoreError = null;

  final List<T> items;

  final PageInfo page;

  final bool loadingMore;

  final Object? loadMoreError;

  bool get hasMore => page.hasMore;
  int get nextPage => page.page + 1;
  bool get isEmpty => items.isEmpty;
  int get length => items.length;

  bool get canLoadMore => hasMore && !loadingMore;

  PagedState<T> withLoadingMore() => PagedState(
        items: items,
        page: page,
        loadingMore: true,
      );

  PagedState<T> withLoadMoreError(Object error) => PagedState(
        items: items,
        page: page,
        loadMoreError: error,
      );

  PagedState<T> append(
    Paginated<T> next, {
    required Object Function(T item) keyOf,
  }) {
    final seen = <Object>{for (final item in items) keyOf(item)};
    final merged = <T>[
      ...items,
      for (final item in next.items)
        if (seen.add(keyOf(item))) item,
    ];
    return PagedState(items: List.unmodifiable(merged), page: next.page);
  }
}
