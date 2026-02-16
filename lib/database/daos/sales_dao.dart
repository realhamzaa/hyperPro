import 'package:drift/drift.dart';
import 'package:hyper_pro/database/app_database.dart';
import 'package:hyper_pro/database/tables/sales_table.dart';
import 'package:hyper_pro/database/tables/sale_items_table.dart';

part 'sales_dao.g.dart';

@DriftAccessor(tables: [Sales, SaleItems])
class SalesDao extends DatabaseAccessor<AppDatabase> with _$SalesDaoMixin {
  SalesDao(AppDatabase db) : super(db);

  // Get all sales
  Future<List<SaleEntity>> getAllSales() {
    return (select(sales)..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]))
        .get();
  }

  // Get sale by ID
  Future<SaleEntity?> getSaleById(int id) {
    return (select(sales)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // Get sale by invoice number
  Future<SaleEntity?> getSaleByInvoiceNumber(String invoiceNumber) {
    return (select(sales)..where((tbl) => tbl.invoiceNumber.equals(invoiceNumber)))
        .getSingleOrNull();
  }

  // Get sales by date range
  Future<List<SaleEntity>> getSalesByDateRange(DateTime startDate, DateTime endDate) {
    return (select(sales)
          ..where((tbl) =>
              tbl.createdAt.isBiggerOrEqualValue(startDate) &
              tbl.createdAt.isSmallerThanValue(endDate.add(const Duration(days: 1))))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]))
        .get();
  }

  // Get today's sales
  Future<List<SaleEntity>> getTodaySales() {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    
    return (select(sales)
          ..where((tbl) =>
              tbl.createdAt.isBiggerOrEqualValue(startOfDay) &
              tbl.createdAt.isSmallerThanValue(endOfDay))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]))
        .get();
  }

  // Get this month's sales
  Future<List<SaleEntity>> getMonthSales(int year, int month) {
    final startOfMonth = DateTime(year, month, 1);
    final endOfMonth = DateTime(year, month + 1, 1);
    
    return (select(sales)
          ..where((tbl) =>
              tbl.createdAt.isBiggerOrEqualValue(startOfMonth) &
              tbl.createdAt.isSmallerThanValue(endOfMonth))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]))
        .get();
  }

  // Get sale items for a sale
  Future<List<SaleItemEntity>> getSaleItems(int saleId) {
    return (select(saleItems)
          ..where((tbl) => tbl.saleId.equals(saleId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.id)]))
        .get();
  }

  // Insert sale with items (transaction)
  Future<int> insertSaleWithItems(
    SalesCompanion sale,
    List<SaleItemsCompanion> items,
  ) async {
    return await transaction(() async {
      final saleId = await into(sales).insert(sale);
      
      for (final item in items) {
        await into(saleItems).insert(
          item.copyWith(saleId: Value(saleId)),
        );
      }
      
      return saleId;
    });
  }

  // Calculate total sales for date range
  Future<double> calculateTotalSales(DateTime startDate, DateTime endDate) async {
    final salesList = await getSalesByDateRange(startDate, endDate);
    return salesList.fold<double>(0, (sum, sale) => sum + sale.total);
  }

  // Calculate today's total sales
  Future<double> calculateTodayTotalSales() async {
    final todaySales = await getTodaySales();
    return todaySales.fold<double>(0, (sum, sale) => sum + sale.total);
  }

  // Calculate this month's total sales
  Future<double> calculateMonthTotalSales(int year, int month) async {
    final monthSales = await getMonthSales(year, month);
    return monthSales.fold<double>(0, (sum, sale) => sum + sale.total);
  }

  // Get top selling products
  Future<List<Map<String, dynamic>>> getTopSellingProducts(int limit) async {
    final query = selectOnly(saleItems)
      ..addColumns([
        saleItems.productId,
        saleItems.productName,
        saleItems.quantity.sum(),
      ])
      ..groupBy([saleItems.productId, saleItems.productName])
      ..orderBy([
        OrderingTerm.desc(saleItems.quantity.sum()),
      ])
      ..limit(limit);

    final results = await query.get();
    return results.map((row) {
      return {
        'productId': row.read(saleItems.productId),
        'productName': row.read(saleItems.productName),
        'totalQuantity': row.read(saleItems.quantity.sum()) ?? 0,
      };
    }).toList();
  }

  // Generate invoice number
  Future<String> generateInvoiceNumber() async {
    final now = DateTime.now();
    final prefix = 'INV-${now.year}${now.month.toString().padLeft(2, '0')}';
    
    final lastSale = await (select(sales)
          ..where((tbl) => tbl.invoiceNumber.like('$prefix%'))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)])
          ..limit(1))
        .getSingleOrNull();

    if (lastSale == null) {
      return '$prefix-0001';
    }

    final lastNumber = int.tryParse(lastSale.invoiceNumber.split('-').last) ?? 0;
    final newNumber = (lastNumber + 1).toString().padLeft(4, '0');
    return '$prefix-$newNumber';
  }

  // Watch sales (real-time updates)
  Stream<List<SaleEntity>> watchAllSales() {
    return (select(sales)..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]))
        .watch();
  }

  // Watch today's sales
  Stream<List<SaleEntity>> watchTodaySales() {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    
    return (select(sales)
          ..where((tbl) =>
              tbl.createdAt.isBiggerOrEqualValue(startOfDay) &
              tbl.createdAt.isSmallerThanValue(endOfDay))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]))
        .watch();
  }
}
