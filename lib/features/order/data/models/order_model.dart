import '../../domain/entities/order_entity.dart';
import '../../../cart/data/models/cart_item_model.dart';
import '../../../cart/domain/entities/cart_item_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.items,
    required super.total,
    required super.status,
    required super.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      items: (json['items'] as List<dynamic>)
          .map((item) => CartItemModel.fromJson(item))
          .toList(),
      total: (json['total'] as num).toDouble(),
      status: OrderStatus.values.firstWhere(
            (e) => e.name == json['status'],
        orElse: () => OrderStatus.active,
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items
          .map((item) => CartItemModel(
        product: item.product as dynamic,
        quantity: item.quantity,
      ).toJson())
          .toList(),
      'total': total,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}