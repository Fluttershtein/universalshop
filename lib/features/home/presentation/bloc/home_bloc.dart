import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../product/domain/usecases/get_all_products.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetAllProducts getAllProducts;

  HomeBloc({required this.getAllProducts}) : super(const HomeInitial()) {
    on<LoadHomeDataEvent>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
      LoadHomeDataEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(const HomeLoading());
    final result = await getAllProducts();
    result.fold(
          (failure) => emit(HomeError(message: failure.message)),
          (products) {
        final featured = products.take(5).toList();
        final popular = products.skip(5).take(5).toList();
        emit(HomeLoaded(
          featuredProducts: featured,
          popularProducts: popular,
        ));
      },
    );
  }
}