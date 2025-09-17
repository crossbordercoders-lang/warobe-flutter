import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';

class OutfitDeleteEvent extends AppEvent {
  final bool refresh;

  final Outfit? outfit;

  const OutfitDeleteEvent({this.refresh = false, this.outfit});

  @override
  List<Object?> get props => [refresh, outfit];
}
