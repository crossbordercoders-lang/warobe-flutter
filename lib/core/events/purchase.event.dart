import 'package:event_bus_plus/event_bus_plus.dart';

class PurchaseEvent extends AppEvent {
  final bool refresh;

  const PurchaseEvent({this.refresh = false});

  @override
  List<Object?> get props => [refresh];
}
