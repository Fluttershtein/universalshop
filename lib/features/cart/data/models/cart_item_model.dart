import '../../domain/entities/cart_item_entity.dart';
import '../../../product/data/models/product_model.dart';

class CartItemModel extends CartItemEntity {
  const CartItemModel({
    required ProductModel product,
    required super.quantity,
  }) : super(product: product);

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': (product as ProductModel).toJson(),
      'quantity': quantity,
    };
  }
}