import 'base_url.dart';

class InventoryEndpoint {
  static String get login => '$baseUrl/auth/login';
  static String get me => '$baseUrl/auth/me';
  static String get dashboard => '$baseUrl/dashboard';
  static String get products => '$baseUrl/products';
  static String product(int productId) => '$products/$productId';
  static String stockMovements(int productId) =>
      '${product(productId)}/stock-movements';
  static String get auditLogs => '$baseUrl/audit-logs';
  static String get users => '$baseUrl/users';
  static String user(int userId) => '$users/$userId';
}
