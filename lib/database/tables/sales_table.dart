import 'package:drift/drift.dart';

@DataClassName('SaleEntity')
class Sales extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get invoiceNumber => text().unique()();
  RealColumn get subtotal => real().check(subtotal.isBiggerOrEqualValue(0))();
  RealColumn get discount => real().withDefault(const Constant(0))();
  TextColumn get discountType => text().withDefault(const Constant('fixed'))(); // fixed or percentage
  RealColumn get total => real().check(total.isBiggerOrEqualValue(0))();
  IntColumn get userId => integer().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
