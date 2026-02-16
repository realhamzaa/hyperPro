import 'package:drift/drift.dart';
import 'package:hyper_pro/database/tables/products_table.dart';
import 'package:hyper_pro/database/tables/sales_table.dart';

@DataClassName('SaleItemEntity')
class SaleItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get saleId => integer().references(Sales, #id, onDelete: KeyAction.cascade)();
  IntColumn get productId => integer().references(Products, #id)();
  TextColumn get productName => text()();
  RealColumn get price => real().check(price.isBiggerOrEqualValue(0))();
  IntColumn get quantity => integer().check(quantity.isBiggerThanValue(0))();
  RealColumn get subtotal => real().check(subtotal.isBiggerOrEqualValue(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
