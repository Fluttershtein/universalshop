import 'package:equatable/equatable.dart';
import '../../../product/domain/entities/product_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<ProductEntity> featuredProducts;
  final List<ProductEntity> popularProducts;

  const HomeLoaded({
    required this.featuredProducts,
    required this.popularProducts,
  });

  @override
  List<Object?> get props => [featuredProducts, popularProducts];
}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}