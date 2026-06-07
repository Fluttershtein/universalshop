import 'package:equatable/equatable.dart';
import '../../domain/entities/order_entity.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderLoading extends OrderState {
  const OrderLoading();
}

class OrdersLoaded extends OrderState {
  final List<OrderEntity> activeOrders;
  final List<OrderEntity> completedOrders;
  final List<OrderEntity> cancelledOrders;

  const OrdersLoaded({
    required this.activeOrders,
    required this.completedOrders,
    required this.cancelledOrders,
  });

  @override
  List<Object?> get props => [activeOrders, completedOrders, cancelledOrders];
}

class OrderPlaced extends OrderState {
  final OrderEntity order;

  const OrderPlaced({required this.order});

  @override
  List<Object?> get props => [order];
}

class OrderError extends OrderState {
  final String message;

  const OrderError({required this.message});

  @override
  List<Object?> get props => [message];
}