import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';

class OutfitUpdateEvent extends AppEvent {
  final bool refresh;

  final Outfit? outfit;

  const OutfitUpdateEvent({this.refresh = false, this.outfit});

  @override
  List<Object?> get props => [refresh, outfit];
}
