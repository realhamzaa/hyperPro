import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:hyper_pro/database/tables/products_table.dart';
import 'package:hyper_pro/database/tables/sales_table.dart';
import 'package:hyper_pro/database/tables/sale_items_table.dart';
import 'package:hyper_pro/database/tables/stock_movements_table.dart';
import 'package:hyper_pro/database/tables/users_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Products,
  Sales,
  SaleItems,
  StockMovements,
  Users,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        
        // Create default admin user with PIN: 1234
        // Hash: 03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4
        await into(users).insert(
          UsersCompanion.insert(
            username: 'admin',
            pinHash: '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4',
            role: const Value('admin'),
          ),
        );
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Handle future migrations
      },
    );
  }

  // Close database connection
  Future<void> closeConnection() => close();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'hyper_pro.db'));
    return NativeDatabase.createInBackground(file);
  });
}
