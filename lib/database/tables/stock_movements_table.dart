import 'package:drift/drift.dart';
import 'package:hyper_pro/database/tables/products_table.dart';

@DataClassName('StockMovementEntity')
class StockMovements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get productId => integer().references(Products, #id)();
  TextColumn get movementType => text()(); // 'in' or 'out'
  IntColumn get quantity => integer().check(quantity.isBiggerThanValue(0))();
  TextColumn get reason => text().nullable()(); // 'sale', 'return', 'adjustment', etc.
  IntColumn get referenceId => integer().nullable()(); // Sale ID or other reference
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
