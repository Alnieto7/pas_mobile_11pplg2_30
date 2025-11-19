import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'book.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE bookmarks(
            product_id INTEGER NOT NULL,
            name TEXT,
            image TEXT,
            rating REAL,
            rating_count INTEGER
          )
        ''');
      },
    );
  }

  /// Insert Data Bookmark
  Future<int> insertBookmark(Map<String, dynamic> item) async {
    final client = await db;

    return await client.insert('bookmarks', {
      'product_id': item['id'],
      'name': item['name'],
      'image': item['image']['medium'],
      'rating': item['rating']['average'],
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// Get All Bookmark Data
  Future<List<Map<String, dynamic>>> getBookmarks() async {
    final client = await db;
    return client.query('bookmarks');
  }

  /// Delete Bookmark By Product ID
  Future<int> deleteBookmarkByProductId(int productId) async {
    final client = await db;
    return await client.delete(
      'bookmarks',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
  }

  /// Check If Exists in DB
  Future<bool> isBookmarked(int productId) async {
    final client = await db;
    final res = await client.query(
      'bookmarks',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    return res.isNotEmpty;
  }

  /// Delete All
  Future<void> clearAllBookmarks() async {
    final client = await db;
    await client.delete('bookmarks');
  }
}
