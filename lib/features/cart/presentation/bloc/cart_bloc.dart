import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/cart_item_entity.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<AddToCartEvent>(_onAddToCart);
    on<RemoveFromCartEvent>(_onRemoveFromCart);
    on<IncrementQuantityEvent>(_onIncrementQuantity);
    on<DecrementQuantityEvent>(_onDecrementQuantity);
    on<ClearCartEvent>(_onClearCart);
  }

  void _onAddToCart(
      AddToCartEvent event,
      Emitter<CartState> emit,
      ) {
    final items = List<CartItemEntity>.from(state.items);
    final index = items.indexWhere(
          (item) => item.product.id == event.product.id,
    );

    if (index != -1) {
      items[index] = items[index].copyWith(
        quantity: items[index].quantity + 1,
      );
    } else {
      items.add(CartItemEntity(product: event.product, quantity: 1));
    }

    emit(state.copyWith(items: items));
  }

  void _onRemoveFromCart(
      RemoveFromCartEvent event,
      Emitter<CartState> emit,
      ) {
    final items = state.items
        .where((item) => item.product.id != event.productId)
        .toList();
    emit(state.copyWith(items: items));
  }

  void _onIncrementQuantity(
      IncrementQuantityEvent event,
      Emitter<CartState> emit,
      ) {
    final items = List<CartItemEntity>.from(state.items);
    final index = items.indexWhere(
          (item) => item.product.id == event.productId,
    );

    if (index != -1) {
      items[index] = items[index].copyWith(
        quantity: items[index].quantity + 1,
      );
    }

    emit(state.copyWith(items: items));
  }

  void _onDecrementQuantity(
      DecrementQuantityEvent event,
      Emitter<CartState> emit,
      ) {
    final items = List<CartItemEntity>.from(state.items);
    final index = items.indexWhere(
          (item) => item.product.id == event.productId,
    );

    if (index != -1) {
      if (items[index].quantity > 1) {
        items[index] = items[index].copyWith(
          quantity: items[index].quantity - 1,
        );
      } else {
        items.removeAt(index);
      }
    }

    emit(state.copyWith(items: items));
  }

  void _onClearCart(
      ClearCartEvent event,
      Emitter<CartState> emit,
      ) {
    emit(const CartState());
  }
}