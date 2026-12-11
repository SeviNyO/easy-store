import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'package:easy_store/core/product_database_schema.dart';

class AppDatabase {
  Future<Database>? _database;

  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    final String path = join(await getDatabasesPath(), 'easy_store.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) => ensureProductTables(db),
      // Version callbacks run in a transaction; the schema check below may
      // need its own transaction to archive an incompatible old table.
      onUpgrade: (db, oldVersion, newVersion) async {},
      onDowngrade: (db, oldVersion, newVersion) async {},
      onOpen: ensureProductTables,
    );
  }
}
