import 'package:drift/drift.dart';
import 'package:hyper_pro/database/app_database.dart';
import 'package:hyper_pro/database/tables/products_table.dart';

part 'products_dao.g.dart';

@DriftAccessor(tables: [Products])
class ProductsDao extends DatabaseAccessor<AppDatabase> with _$ProductsDaoMixin {
  ProductsDao(AppDatabase db) : super(db);

  // Get all active products
  Future<List<ProductEntity>> getAllProducts() {
    return (select(products)
          ..where((tbl) => tbl.isActive.equals(true))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
  }

  // Get product by ID
  Future<ProductEntity?> getProductById(int id) {
    return (select(products)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // Get product by barcode
  Future<ProductEntity?> getProductByBarcode(String barcode) {
    return (select(products)..where((tbl) => tbl.barcode.equals(barcode)))
        .getSingleOrNull();
  }

  // Search products by name or barcode
  Future<List<ProductEntity>> searchProducts(String query) {
    final searchTerm = '%${query.toLowerCase()}%';
    return (select(products)
          ..where((tbl) =>
              tbl.name.lower().like(searchTerm) |
              tbl.barcode.lower().like(searchTerm))
          ..where((tbl) => tbl.isActive.equals(true))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
  }

  // Get products by category
  Future<List<ProductEntity>> getProductsByCategory(String category) {
    return (select(products)
          ..where((tbl) => tbl.category.equals(category))
          ..where((tbl) => tbl.isActive.equals(true))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
  }

  // Get low stock products (stock < 10)
  Future<List<ProductEntity>> getLowStockProducts() {
    return (select(products)
          ..where((tbl) => tbl.stock.isSmallerThanValue(10))
          ..where((tbl) => tbl.isActive.equals(true))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.stock)]))
        .get();
  }

  // Insert product
  Future<int> insertProduct(ProductsCompanion product) {
    return into(products).insert(product);
  }

  // Update product
  Future<bool> updateProduct(ProductEntity product) {
    return update(products).replace(product);
  }

  // Update product stock
  Future<int> updateProductStock(int productId, int newStock) {
    return (update(products)..where((tbl) => tbl.id.equals(productId)))
        .write(ProductsCompanion(
      stock: Value(newStock),
      updatedAt: Value(DateTime.now()),
    ));
  }

  // Soft delete product (set isActive to false)
  Future<int> deleteProduct(int id) {
    return (update(products)..where((tbl) => tbl.id.equals(id)))
        .write(const ProductsCompanion(isActive: Value(false)));
  }

  // Hard delete product
  Future<int> hardDeleteProduct(int id) {
    return (delete(products)..where((tbl) => tbl.id.equals(id))).go();
  }

  // Watch all products (real-time updates)
  Stream<List<ProductEntity>> watchAllProducts() {
    return (select(products)
          ..where((tbl) => tbl.isActive.equals(true))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .watch();
  }

  // Watch product by ID
  Stream<ProductEntity?> watchProductById(int id) {
    return (select(products)..where((tbl) => tbl.id.equals(id)))
        .watchSingleOrNull();
  }
}
