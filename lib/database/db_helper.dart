import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/tvshow_model.dart';

class DBHelper {
  static final DBHelper instance = DBHelper();
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  _initDB() async {
    String path = join(await getDatabasesPath(), "bookmark.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute("""
          CREATE TABLE bookmark(
            id INTEGER PRIMARY KEY,
            name TEXT,
            image TEXT,
            summary TEXT
          )
        """);
      },
    );
  }

  Future<int> addBookmark(TvShowModel tv) async {
    final db = await database;
    return await db.insert("bookmark", tv.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<TvShowModel>> getBookmarks() async {
    final db = await database;
    final res = await db.query("bookmark");
    return res.map((e) => TvShowModel.fromMap(e)).toList();
  }

  Future<int> deleteBookmark(int id) async {
    final db = await database;
    return await db.delete("bookmark", where: "id = ?", whereArgs: [id]);
  }
}
