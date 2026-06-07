import 'package:get_it/get_it.dart';
import 'core/network/dio_client.dart';

// Product
import 'features/product/data/datasources/product_remote_datasource.dart';
import 'features/product/data/repositories/product_repository_impl.dart';
import 'features/product/domain/repositories/product_repository.dart';
import 'features/product/domain/usecases/get_all_products.dart';
import 'features/product/domain/usecases/get_products_by_category.dart';
import 'features/product/presentation/bloc/product_bloc.dart';

// Home
import 'features/home/presentation/bloc/home_bloc.dart';

// Cart
import 'features/cart/presentation/bloc/cart_bloc.dart';

// Search
import 'features/search/presentation/bloc/search_bloc.dart';

// Order
import 'features/order/presentation/bloc/order_bloc.dart';

// Profile
import 'features/profile/presentation/bloc/profile_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ─── Core ───────────────────────────────────────────
  sl.registerLazySingleton<DioClient>(() => DioClient());

  // ─── Product ────────────────────────────────────────
  // DataSource
  sl.registerLazySingleton<ProductRemoteDataSource>(
        () => ProductRemoteDataSourceImpl(dioClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<ProductRepository>(
        () => ProductRepositoryImpl(remoteDataSource: sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetAllProducts(sl()));
  sl.registerLazySingleton(() => GetProductsByCategory(sl()));

  // Bloc
  sl.registerFactory(
        () => ProductBloc(
      getAllProducts: sl(),
      getProductsByCategory: sl(),
      repository: sl(), // ✅ qo'shildi
    ),
  );

  // ─── Home ───────────────────────────────────────────
  sl.registerFactory(
        () => HomeBloc(getAllProducts: sl()),
  );

  // ─── Cart ───────────────────────────────────────────
  sl.registerFactory(() => CartBloc());

  // ─── Search ─────────────────────────────────────────
  sl.registerFactory(
        () => SearchBloc(getAllProducts: sl()),
  );

  // ─── Order ──────────────────────────────────────────
  sl.registerFactory(() => OrderBloc());

  // ─── Profile ────────────────────────────────────────
  sl.registerFactory(() => ProfileBloc());
}