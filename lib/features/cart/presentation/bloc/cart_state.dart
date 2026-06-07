import 'package:equatable/equatable.dart';
import '../../domain/entities/cart_item_entity.dart';

class CartState extends Equatable {
  final List<CartItemEntity> items;

  const CartState({this.items = const []});

  CartState copyWith({List<CartItemEntity>? items}) {
    return CartState(items: items ?? this.items);
  }

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get discount => 4.0;

  double get deliveryCharges => 2.0;

  double get total => subtotal - discount + deliveryCharges;

  bool isInCart(int productId) =>
      items.any((item) => item.product.id == productId);

  @override
  List<Object?> get props => [items];
}