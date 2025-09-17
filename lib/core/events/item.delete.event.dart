import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';

class ItemDeleteEvent extends AppEvent {
  final bool refresh;

  final Wardrobe? wardrobe;

  const ItemDeleteEvent({this.refresh = false, this.wardrobe});

  @override
  List<Object?> get props => [refresh, wardrobe];
}
