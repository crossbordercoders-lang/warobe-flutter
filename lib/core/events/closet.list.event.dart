import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';

class ClosetListEvent extends AppEvent {
  final bool refresh;

  final Closet? closet;

  const ClosetListEvent({this.refresh = false, this.closet});

  @override
  List<Object?> get props => [refresh];
}
