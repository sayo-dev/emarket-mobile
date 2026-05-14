part of 'vendor_order_bloc.dart';

abstract class VendorOrderEvent extends Equatable {
  const VendorOrderEvent();

  @override
  List<Object> get props => [];
}

class VendorOrdersRequested extends VendorOrderEvent {}

class VendorOrderMarkShipped extends VendorOrderEvent {
  final int itemId;
  final String trackingNumber;
  final String courier;

  const VendorOrderMarkShipped(this.itemId, this.trackingNumber, this.courier);

  @override
  List<Object> get props => [itemId, trackingNumber, courier];
}

class VendorOrderMarkDelivered extends VendorOrderEvent {
  final int itemId;

  const VendorOrderMarkDelivered(this.itemId);

  @override
  List<Object> get props => [itemId];
}
