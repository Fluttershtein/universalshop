import 'package:equatable/equatable.dart';
import '../../../cart/domain/entities/cart_item_entity.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

class PlaceOrderEvent extends OrderEvent {
  final List<CartItemEntity> items;
  final double total;

  const PlaceOrderEvent({
    required this.items,
    required this.total,
  });

  @override
  List<Object?> get props => [items, total];
}

class LoadOrdersEvent extends OrderEvent {
  const LoadOrdersEvent();
}

class CancelOrderEvent extends OrderEvent {
  final String orderId;

  const CancelOrderEvent({required this.orderId});

  @override
  List<Object?> get props => [orderId];
}