import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_all_products.dart';
import '../../domain/usecases/get_products_by_category.dart';
import '../../domain/repositories/product_repository.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetAllProducts getAllProducts;
  final GetProductsByCategory getProductsByCategory;
  final ProductRepository repository;

  ProductBloc({
    required this.getAllProducts,
    required this.getProductsByCategory,
    required this.repository,
  }) : super(const ProductInitial()) {
    on<GetAllProductsEvent>(_onGetAllProducts);
    on<GetProductsByCategoryEvent>(_onGetProductsByCategory);
    on<GetProductByIdEvent>(_onGetProductById); // ✅ qo'shildi
  }

  Future<void> _onGetAllProducts(
      GetAllProductsEvent event,
      Emitter<ProductState> emit,
      ) async {
    emit(const ProductLoading());
    final result = await getAllProducts();
    result.fold(
          (failure) => emit(ProductError(message: failure.message)),
          (products) => emit(ProductsLoaded(products: products)),
    );
  }

  Future<void> _onGetProductsByCategory(
      GetProductsByCategoryEvent event,
      Emitter<ProductState> emit,
      ) async {
    emit(const ProductLoading());
    final result = await getProductsByCategory(event.category);
    result.fold(
          (failure) => emit(ProductError(message: failure.message)),
          (products) => emit(ProductsLoaded(products: products)),
    );
  }

  Future<void> _onGetProductById(
      GetProductByIdEvent event,
      Emitter<ProductState> emit,
      ) async {
    emit(const ProductLoading());
    final result = await repository.getProductById(event.id);
    result.fold(
          (failure) => emit(ProductError(message: failure.message)),
          (product) => emit(ProductDetailLoaded(product: product)),
    );
  }
}