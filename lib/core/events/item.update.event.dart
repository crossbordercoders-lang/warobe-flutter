import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';

class ItemUpdateEvent extends AppEvent {
  final bool refresh;

  final Wardrobe? wardrobe;

  const ItemUpdateEvent({this.refresh = false, this.wardrobe});

  @override
  List<Object?> get props => [refresh, wardrobe];
}
