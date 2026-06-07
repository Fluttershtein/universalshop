class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://fakestoreapi.com';

  static const String products = '/products';
  static const String categories = '/products/categories';

  static String productById(int id) => '/products/$id';
  static String productsByCategory(String category) =>
      '/products/category/$category';
  static String productsLimit(int limit) => '/products?limit=$limit';
}