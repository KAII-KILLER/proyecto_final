import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:proyecto_final/data/models/task.dart';
import 'package:proyecto_final/data/task_repository.dart';

void main() {
  // Initialize FFI
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  TestWidgetsFlutterBinding.ensureInitialized();

  group('TaskRepository Tests', () {
    late TaskRepository repo;

    setUp(() async {
      final db = await openDatabase(
        ':memory:',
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
      repo = TaskRepository(db: db);
    });

    tearDown(() async {
      // No need to clean since it's in memory
    });

    test('should insert and retrieve a task', () async {
      final task = Task(title: "Comprar leche", date: DateTime.now());
      await repo.insertTask(task);

      final tasks = await repo.getAllTasks();
      expect(tasks.isNotEmpty, true);
      expect(tasks.first.title, "Comprar leche");
    });
  });
}
