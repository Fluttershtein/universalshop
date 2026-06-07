import 'package:equatable/equatable.dart';
import '../../../product/domain/entities/product_entity.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class AddToCartEvent extends CartEvent {
  final ProductEntity product;

  const AddToCartEvent({required this.product});

  @override
  List<Object?> get props => [product];
}

class RemoveFromCartEvent extends CartEvent {
  final int productId;

  const RemoveFromCartEvent({required this.productId});

  @override
  List<Object?> get props => [productId];
}

class IncrementQuantityEvent extends CartEvent {
  final int productId;

  const IncrementQuantityEvent({required this.productId});

  @override
  List<Object?> get props => [productId];
}

class DecrementQuantityEvent extends CartEvent {
  final int productId;

  const DecrementQuantityEvent({required this.productId});

  @override
  List<Object?> get props => [productId];
}

class ClearCartEvent extends CartEvent {
  const ClearCartEvent();
}