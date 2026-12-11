import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database>? _database;

  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    final String path = join(await getDatabasesPath(), 'easy_store.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          create table favorites (
            id integer primary key,
            title text,
            description text,
            category text,
            price real,
            rating real,
            stock integer,
            brand text,
            thumbnail text
          )
        ''');
        await db.execute('''
          create table cart_items (
            id integer primary key,
            title text,
            price real,
            thumbnail text,
            quantity integer
          )
        ''');
      },
    );
  }
}
