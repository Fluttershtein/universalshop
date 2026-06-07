import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../product/domain/usecases/get_all_products.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final GetAllProducts getAllProducts;

  SearchBloc({required this.getAllProducts}) : super(const SearchInitial()) {
    on<SearchProductsEvent>(_onSearchProducts);
    on<ClearSearchEvent>(_onClearSearch);
    on<ApplyFilterEvent>(_onApplyFilter);
  }

  Future<void> _onSearchProducts(
      SearchProductsEvent event,
      Emitter<SearchState> emit,
      ) async {
    if (event.query.isEmpty) {
      emit(const SearchInitial());
      return;
    }

    emit(const SearchLoading());

    final result = await getAllProducts();
    result.fold(
          (failure) => emit(SearchError(message: failure.message)),
          (products) {
        final filtered = products
            .where(
              (p) => p.title.toLowerCase().contains(
            event.query.toLowerCase(),
          ),
        )
            .toList();

        if (filtered.isEmpty) {
          emit(const SearchEmpty());
        } else {
          emit(SearchLoaded(results: filtered, query: event.query));
        }
      },
    );
  }

  void _onClearSearch(
      ClearSearchEvent event,
      Emitter<SearchState> emit,
      ) {
    emit(const SearchInitial());
  }

  Future<void> _onApplyFilter(
      ApplyFilterEvent event,
      Emitter<SearchState> emit,
      ) async {
    emit(const SearchLoading());

    final result = await getAllProducts();
    result.fold(
          (failure) => emit(SearchError(message: failure.message)),
          (products) {
        var filtered = products.where((p) {
          final inPriceRange =
              p.price >= event.minPrice && p.price <= event.maxPrice;
          return inPriceRange;
        }).toList();

        if (filtered.isEmpty) {
          emit(const SearchEmpty());
        } else {
          emit(SearchLoaded(results: filtered, query: ''));
        }
      },
    );
  }
}