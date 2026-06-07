import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/order_entity.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final List<OrderEntity> _orders = [];

  OrderBloc() : super(const OrderInitial()) {
    on<PlaceOrderEvent>(_onPlaceOrder);
    on<LoadOrdersEvent>(_onLoadOrders);
    on<CancelOrderEvent>(_onCancelOrder);
  }

  void _onPlaceOrder(
      PlaceOrderEvent event,
      Emitter<OrderState> emit,
      ) {
    final order = OrderEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: event.items,
      total: event.total,
      status: OrderStatus.active,
      createdAt: DateTime.now(),
    );

    _orders.add(order);
    emit(OrderPlaced(order: order));
    add(const LoadOrdersEvent());
  }

  void _onLoadOrders(
      LoadOrdersEvent event,
      Emitter<OrderState> emit,
      ) {
    final active = _orders
        .where((o) => o.status == OrderStatus.active)
        .toList();
    final completed = _orders
        .where((o) => o.status == OrderStatus.completed)
        .toList();
    final cancelled = _orders
        .where((o) => o.status == OrderStatus.cancelled)
        .toList();

    emit(OrdersLoaded(
      activeOrders: active,
      completedOrders: completed,
      cancelledOrders: cancelled,
    ));
  }

  void _onCancelOrder(
      CancelOrderEvent event,
      Emitter<OrderState> emit,
      ) {
    final index = _orders.indexWhere((o) => o.id == event.orderId);
    if (index != -1) {
      _orders[index] = OrderEntity(
        id: _orders[index].id,
        items: _orders[index].items,
        total: _orders[index].total,
        status: OrderStatus.cancelled,
        createdAt: _orders[index].createdAt,
      );
    }
    add(const LoadOrdersEvent());
  }
}