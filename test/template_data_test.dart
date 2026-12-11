import 'package:easy_store/core/product_database_schema.dart';
import 'package:easy_store/features/cart/infrastructure/local/cart_item_entity.dart';
import 'package:easy_store/features/favorites/infrastructure/local/favorite_product_entity.dart';
import 'package:easy_store/features/home/infrastructure/remote/product_dto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';

void main() {
  test('DummyJSON product keeps its required fields and optional brand', () {
    final dto = ProductDto.fromJson({
      'id': 16,
      'title': 'Apple',
      'description': 'Fresh apple',
      'category': 'groceries',
      'price': 1.99,
      'rating': 4.19,
      'stock': 8,
      'thumbnail': 'https://dummyjson.com/apple.webp',
    });
    expect(dto.title, 'Apple');
    expect(dto.brand, isNull);
    expect(dto.rating, 4.19);
  });

  test('stored nulls do not crash favorites or cart', () {
    final favorite = FavoriteProductEntity.fromMap({
      'id': 1,
      'title': null,
      'price': null,
      'rating': null,
      'stock': null,
    });
    expect(favorite.title, '');
    expect(favorite.rating, 0.0);
    expect(FavoriteProductEntity.fromMap(favorite.toMap()).title, '');

    final cart = CartItemEntity.fromMap({'id': 1, 'title': null});
    expect(cart.title, '');
    expect(cart.quantity, 1);
    expect(CartItemEntity.fromMap(cart.toMap()).quantity, 1);
  });

  test('new database creates both tables', () async {
    final db = _SchemaDatabase();
    await ensureProductTables(db);
    expect(db.tables['favorites'], contains('title'));
    expect(db.tables['cart_items'], contains('quantity'));
  });

  test('old series favorites are kept and missing cart is created', () async {
    final db = _SchemaDatabase()
      ..tables['favorites'] = {'id', 'name', 'image'}
      ..rows['favorites'] = [
        {'id': 1, 'name': 'Old series'},
      ];
    await ensureProductTables(db);
    final backup = db.tables.keys.singleWhere(
      (table) => table.startsWith('favorites_legacy_'),
    );
    expect(db.rows[backup], [
      {'id': 1, 'name': 'Old series'},
    ]);
    expect(db.tables['favorites'], contains('title'));
    expect(db.tables['cart_items'], contains('quantity'));

    await ensureProductTables(db);
    expect(
      db.tables.keys.where((table) => table.startsWith('favorites_legacy_')),
      hasLength(1),
    );
  });

  test(
    'existing product favorites remain visible when cart is missing',
    () async {
      final db = _SchemaDatabase()
        ..tables['favorites'] = {
          'id',
          'title',
          'description',
          'category',
          'price',
          'rating',
          'stock',
          'brand',
          'thumbnail',
        }
        ..rows['favorites'] = [
          {'id': 1, 'title': 'Apple'},
        ];
      await ensureProductTables(db);
      expect(db.rows['favorites'], [
        {'id': 1, 'title': 'Apple'},
      ]);
      expect(db.tables['cart_items'], contains('quantity'));
      expect(
        db.tables.keys.where((name) => name.contains('_legacy_')),
        isEmpty,
      );
    },
  );
}

// Tests the migration decisions without requiring an Android emulator.
class _SchemaDatabase implements Database, Transaction {
  final tables = <String, Set<String>>{};
  final rows = <String, List<Map<String, Object?>>>{};

  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) async {
    final name = sql.split('(').last.split(')').first;
    return [
      for (final column in tables[name] ?? <String>{}) {'name': column},
    ];
  }

  @override
  Future<void> execute(String sql, [List<Object?>? arguments]) async {
    final create = RegExp(
      r'CREATE TABLE (\w+) \(',
      caseSensitive: false,
    ).firstMatch(sql);
    if (create != null) {
      final name = create.group(1)!;
      tables[name] = {
        for (final match in RegExp(
          r'^\s*(\w+)\s+(?:INTEGER|TEXT|REAL)\b',
          multiLine: true,
          caseSensitive: false,
        ).allMatches(sql))
          match.group(1)!,
      };
      rows[name] = [];
      return;
    }
    final rename = RegExp(
      r'ALTER TABLE (\w+) RENAME TO (\w+)',
      caseSensitive: false,
    ).firstMatch(sql);
    if (rename != null) {
      final oldName = rename.group(1)!;
      final newName = rename.group(2)!;
      tables[newName] = tables.remove(oldName)!;
      rows[newName] = rows.remove(oldName)!;
      return;
    }
    throw UnsupportedError(sql);
  }

  @override
  Future<T> transaction<T>(
    Future<T> Function(Transaction txn) action, {
    bool? exclusive,
  }) => action(this);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
