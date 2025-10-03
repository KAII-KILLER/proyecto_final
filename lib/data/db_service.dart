import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import './models/task.dart';

class DBService {
  static Database? _db;

  static Future<Database> init() async {
    if (_db != null) return _db!;
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'couplescare.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE tasks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT,
            date TEXT,
            isCompleted INTEGER DEFAULT 0
          )
        ''');
      },
    );
    return _db!;
  }

  static Future<List<Task>> getAllTasks() async {
    final db = await init();
    final maps = await db.query('tasks');
    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  static Future<int> insertTask(Task task) async {
    final db = await init();
    return await db.insert('tasks', task.toMap());
  }

  static Future<int> deleteTask(int id) async {
    final db = await init();
    return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
