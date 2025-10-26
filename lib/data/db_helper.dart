import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/alloy.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;
  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'material_alloy.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
        CREATE TABLE alloys(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          composition TEXT,
          meltingPoint REAL,
          conductivity REAL,
          hardness REAL
        )
        ''' );
      },
    );
  }

  // CRUD
  Future<int> insertAlloy(Alloy a) async {
    final dbClient = await db;
    return await dbClient.insert('alloys', a.toMap());
  }

  Future<List<Alloy>> getAlloys() async {
    final dbClient = await db;
    final maps = await dbClient.query('alloys', orderBy: 'id DESC');
    return maps.map((m) => Alloy.fromMap(m)).toList();
  }

  Future<int> updateAlloy(Alloy a) async {
    final dbClient = await db;
    return await dbClient.update('alloys', a.toMap(), where: 'id = ?', whereArgs: [a.id]);
  }

  Future<int> deleteAlloy(int id) async {
    final dbClient = await db;
    return await dbClient.delete('alloys', where: 'id = ?', whereArgs: [id]);
  }
}
