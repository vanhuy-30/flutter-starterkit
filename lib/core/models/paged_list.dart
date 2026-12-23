/// The part of a long list that is loaded so far.
///
/// See `NotificationsNotifier` for how to load the next page, and
/// `NotificationsPage` for how to show it.
class PagedList<T> {
  final List<T> items;

  /// Where the next page starts, as sent by the server. Null on the last page.
  final String? nextCursor;
  final bool isLoadingMore;

  /// Why the next page could not be loaded.
  final Object? loadMoreError;

  const PagedList(
    this.items, {
    this.nextCursor,
    this.isLoadingMore = false,
    this.loadMoreError,
  });

  bool get hasMore => nextCursor != null;

  PagedList<T> loadingMore() =>
      PagedList(items, nextCursor: nextCursor, isLoadingMore: true);

  PagedList<T> loadMoreFailed(Object error) =>
      PagedList(items, nextCursor: nextCursor, loadMoreError: error);

  /// Adds the next page.
  PagedList<T> followedBy(PagedList<T> page) =>
      PagedList([...items, ...page.items], nextCursor: page.nextCursor);

  PagedList<T> map(T Function(T item) change) => PagedList(
    [for (final item in items) change(item)],
    nextCursor: nextCursor,
    isLoadingMore: isLoadingMore,
    loadMoreError: loadMoreError,
  );
}
