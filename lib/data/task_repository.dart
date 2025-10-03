import 'package:sqflite/sqflite.dart';
import 'models/task.dart';
import 'db_service.dart';

class TaskRepository {
  Database? _db;

  TaskRepository({Database? db}) : _db = db;

  Future<Database> _getDb() async {
    if (_db != null) return _db!;
    return await DBService.init();
  }

  Future<List<Task>> getAllTasks() async {
    final db = await _getDb();
    final List<Map<String, dynamic>> maps = await db.query('tasks');
    return List.generate(maps.length, (i) {
      return Task.fromMap(maps[i]);
    });
  }

  Future<int> insertTask(Task task) async {
    final db = await _getDb();
    final id = await db.insert(
      'tasks',
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    task.id = id;
    return id;
  }

  Future<void> deleteTask(int id) async {
    final db = await _getDb();
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
