import 'package:flutter/widgets.dart';

/// Mixin to give infinite behaviour
/// to a list widget
mixin InfiniteScrollableMixin {
  bool _endReachedTriggered = true;
  bool _endReachedCallbackProcessing = false;
  bool _topReachedTriggered = true;
  bool _topReachedCallbackProcessing = false;

  /// If this listview is controlled by another ScrollController
  ///
  /// Used to handle scroll notification or not
  bool get hasExternalScrollController;

  /// Top reached offset
  double get topReachedOffset;

  /// Callback called when the top is reached
  Future<void> Function()? get onTopReached;

  /// End reached offset
  double get endReachedOffset;

  /// Callback called when the end is reached
  Future<void> Function()? get onEndReached;

  /// Handle scroll notification
  @mustCallSuper
  Future<void> handleScrollNotification(ScrollNotification notification) async {
    if (notification is ScrollUpdateNotification &&
        !hasExternalScrollController) {
      await _handleScrollChange(
        notification.metrics.extentAfter,
        notification.metrics.extentBefore,
      );
    }
  }

  /// Listen scroll controller (mostly external scroll controller)
  @mustCallSuper
  @protected
  Future<void> listenScrollController(ScrollController scrollController) async {
    try {
      await _handleScrollChange(
        scrollController.position.extentAfter,
        scrollController.position.extentBefore,
      );
    } catch (e) {
      //
    }
  }

  Future<void> _handleScrollChange(
    double extentAfter,
    double extentBefore,
  ) async {
    if (extentAfter <= endReachedOffset) {
      if (!_endReachedTriggered) {
        if (onEndReached != null) {
          _endReachedCallbackProcessing = true;
          onEndReached!().whenComplete(
            () => _endReachedCallbackProcessing = false,
          );
        }
        _endReachedTriggered = true;
      }
    } else if (!_endReachedCallbackProcessing) {
      _endReachedTriggered = false;
    }
    if (extentBefore <= topReachedOffset) {
      if (!_topReachedTriggered) {
        if (onTopReached != null) {
          _topReachedCallbackProcessing = true;
          onTopReached!().whenComplete(
            () => _topReachedCallbackProcessing = false,
          );
        }
        _topReachedTriggered = true;
      }
    } else if (!_topReachedCallbackProcessing) {
      _topReachedTriggered = false;
    }
  }
}
