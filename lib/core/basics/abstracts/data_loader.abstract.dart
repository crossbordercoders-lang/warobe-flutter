// ignore_for_file: public_member_api_docs

import 'package:flutter/foundation.dart';

import '../supports/tuple.dart';

typedef StateChangeCallback<T> = void Function(DataLoaderState<T> newState);

abstract class DataLoader<T> {
  final StateChangeCallback<T> onStateUpdate;
  DataLoaderState<T> _state;
  DataLoader(
    this.onStateUpdate,
    DataLoaderState<T> initalState,
  ) : _state = initalState;

  DataLoaderState<T> get state => _state;

  @mustCallSuper
  void onRefreshStart() {
    _state = _state.copyWith(refreshing: true);
    onStateUpdate(_state);
  }

  @mustCallSuper
  void onRefreshEnd() {
    _state = _state.copyWith(refreshing: false);
    onStateUpdate(_state);
  }

  @mustCallSuper
  void onLoadStart() {
    _state = _state.copyWith(loading: true);
    onStateUpdate(_state);
  }

  @mustCallSuper
  void onLoadEnd() {
    _state = _state.copyWith(loading: false);
    onStateUpdate(_state);
  }

  @protected
  @nonVirtual
  void setState(DataLoaderState<T> state) {
    _state = state;
  }

  Future<void> refresh() async {
    onRefreshStart();
    try {
      await load();
      onRefreshEnd();
    } catch (e) {
      onRefreshEnd();
      rethrow;
    }
  }

  Future<void> resetAndRefresh() async {
    _state = _state.reset();
    await refresh();
  }

  Future<void> load() async {
    onLoadStart();
    try {
      final T data = await loader();
      _state = _state.copyWith(data: data);
      onLoadEnd();
    } catch (e) {
      onLoadEnd();
      rethrow;
      //
    }
  }

  Future<T> loader();
}

abstract class PaginableDataLoader<T, P extends IPaginableData>
    extends DataLoader<Iterable<T>> {
  P _pagination;
  final P initialPagination;

  PaginableDataLoader(
    super.onStateUpdate,
    super.initalState,
    this.initialPagination,
  ) : _pagination = initialPagination;

  @override
  @mustCallSuper
  Future<void> refresh() {
    _pagination = initialPagination;
    return super.refresh();
  }

  @nonVirtual
  Future<void> loadMore() async {
    if (_pagination.hasNextPage == true) {
      load();
    }
    return;
  }

  @override
  @nonVirtual
  Future<Iterable<T>> loader() async {
    final Tuple<Iterable<T>, P> result = await paginateLoader(_pagination);
    _pagination = result.second;
    if (state.refreshing || state.data == null) {
      return result.first;
    }
    return <T>[...state.data!, ...result.first];
  }

  Future<Tuple<Iterable<T>, P>> paginateLoader(P pagination);
}

class DataLoaderState<T> {
  final bool loading;
  final bool refreshing;
  final T? data;

  /// Constructor
  DataLoaderState({
    this.loading = false,
    this.refreshing = false,
    this.data,
  });

  DataLoaderState<T> copyWith({
    bool? loading,
    bool? refreshing,
    T? data,
  }) {
    return DataLoaderState<T>(
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      data: data ?? this.data,
    );
  }

  DataLoaderState<T> reset({
    bool? loading,
    bool? refreshing,
    T? data,
  }) {
    return DataLoaderState<T>(
      loading: loading ?? false,
      refreshing: refreshing ?? false,
      data: data,
    );
  }
}

abstract class IPaginableData {
  bool get hasNextPage;
}
