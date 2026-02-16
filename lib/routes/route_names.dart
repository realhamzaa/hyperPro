class RouteNames {
  RouteNames._();

  // Auth
  static const String splash = '/';
  static const String login = '/login';

  // Main Navigation
  static const String pos = '/pos';
  static const String products = '/products';
  static const String invoices = '/invoices';
  static const String stock = '/stock';
  static const String reports = '/reports';
  static const String settings = '/settings';

  // Products
  static const String productForm = '/products/form';
  static const String productDetails = '/products/:id';

  // Invoices
  static const String invoiceDetails = '/invoices/:id';

  // Reports
  static const String detailedReport = '/reports/detailed';

  // Backup
  static const String backup = '/backup';
}
