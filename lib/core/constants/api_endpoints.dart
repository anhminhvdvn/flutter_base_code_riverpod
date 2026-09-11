abstract final class ApiEndpoints {
  // Auth
  static const String login = '/auth/login';
  static const String me = '/auth/me';
  static const String refresh = '/auth/refresh';

  // Products & Carts (DummyJSON)
  static const String products = '/products';
  static String productDetail(int id) => '/products/$id';
  static String productsByCategory(String category) => '/products/category/$category';

  static const String carts = '/carts';
  static const String users = '/users';
}
