import 'package:sqflite/sqflite.dart';

const String _favoritesTable = '''
  CREATE TABLE favorites (
    id INTEGER PRIMARY KEY,
    title TEXT,
    description TEXT,
    category TEXT,
    price REAL,
    rating REAL,
    stock INTEGER,
    brand TEXT,
    thumbnail TEXT
  )
''';

const String _cartTable = '''
  CREATE TABLE cart_items (
    id INTEGER PRIMARY KEY,
    title TEXT,
    price REAL,
    thumbnail TEXT,
    quantity INTEGER
  )
''';

/// Ensures an old installation can use the product template without losing
/// tables created for another model (for example, a previous series exercise).
Future<void> ensureProductTables(Database db) async {
  await _ensureTable(db, 'favorites', {
    'id',
    'title',
    'description',
    'category',
    'price',
    'rating',
    'stock',
    'brand',
    'thumbnail',
  }, _favoritesTable);
  await _ensureTable(db, 'cart_items', {
    'id',
    'title',
    'price',
    'thumbnail',
    'quantity',
  }, _cartTable);
}

Future<void> _ensureTable(
  Database db,
  String table,
  Set<String> requiredColumns,
  String createSql,
) async {
  final columns = await db.rawQuery('PRAGMA table_info($table)');
  if (columns.isEmpty) {
    await db.execute(createSql);
    return;
  }

  final names = columns.map((column) => column['name']).toSet();
  if (requiredColumns.every(names.contains)) return;

  // A series favorite cannot be read as a Product. Keep its rows in a backup
  // rather than deleting them or inventing product fields for them.
  await db.transaction((txn) async {
    final backup = '${table}_legacy_${DateTime.now().microsecondsSinceEpoch}';
    await txn.execute('ALTER TABLE $table RENAME TO $backup');
    await txn.execute(createSql);
  });
}
