import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';

class ClosetListEvent extends AppEvent {
  final bool refresh;

  final bool isNew;

  final Closet? closet;

  const ClosetListEvent({
    this.refresh = false,
    this.isNew = false,
    this.closet,
  });

  @override
  List<Object?> get props => [refresh];
}
