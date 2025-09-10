import 'package:sqflite/sqflite.dart';

import '../model/local_database.dart';
import '../model/restaurant.dart';

class LocalDatabaseService {
  static const String _databaseName = 'restaurant-app.db';
  static const String _tableName = 'restaurant';
  static const int version = 1;

  Future<void> createTables(Database database) async {
    await database.execute("""
      CREATE TABLE IF NOT EXISTS $_tableName (
        id TEXT PRIMARY KEY,
        name TEXT,
        description TEXT,
        city TEXT,
        address TEXT,
        pictureId TEXT,
        categories TEXT,
        menus TEXT,
        rating REAL,
        customerReviews TEXT,
        favorite INTEGER
        )
        """);
  }

  Future<Database> _initializeDb() async {
    return openDatabase(
      _databaseName,
      version: version,
      onCreate: (db, version) async {
        await createTables(db);
      },
    );
  }

  Future<int> insertItem(Restaurant restaurant) async {
    final db = await _initializeDb();
    final data = restaurant.toDbMap();

    final id = await db.insert(
      _tableName,
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return id;
  }

  Future<List<Restaurant>?> getItemAll() async {
    final db = await _initializeDb();
    final result = await db.query(_tableName);

    return result.map((result) => RestaurantDb.fromDbMap(result)).toList();
  }

  Future<Restaurant?> getItemById(String id) async {
    final db = await _initializeDb();
    final result = await db.query(
      _tableName,
      where: "id = ?",
      whereArgs: [id],
      limit: 1,
    );

    return result.isEmpty ? null : RestaurantDb.fromDbMap(result.first);
  }

  Future<int> removeItem(String id) async {
    final db = await _initializeDb();
    return await db.delete(_tableName, where: "id = ?", whereArgs: [id]);
  }
}
