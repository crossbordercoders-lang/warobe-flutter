import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';

class ClosetDeleteEvent extends AppEvent {
  final bool refresh;

  final Closet? closet;

  const ClosetDeleteEvent({this.refresh = false, this.closet});

  @override
  List<Object?> get props => [refresh];
}
