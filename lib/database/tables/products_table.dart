import 'package:drift/drift.dart';

@DataClassName('ProductEntity')
class Products extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 255)();
  RealColumn get price => real().check(price.isBiggerOrEqualValue(0))();
  TextColumn get barcode => text().withLength(max: 255).nullable()();
  IntColumn get stock => integer().withDefault(const Constant(0))();
  TextColumn get category => text().withLength(max: 100).nullable()();
  TextColumn get imageUrl => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
