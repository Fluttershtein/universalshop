import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class GetAllProductsEvent extends ProductEvent {
  const GetAllProductsEvent();
}

class GetProductsByCategoryEvent extends ProductEvent {
  final String category;

  const GetProductsByCategoryEvent({required this.category});

  @override
  List<Object?> get props => [category];
}

class GetProductByIdEvent extends ProductEvent {
  final int id;

  const GetProductByIdEvent({required this.id});

  @override
  List<Object?> get props => [id];
}