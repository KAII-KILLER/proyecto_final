import 'package:get/get.dart';
import '../data/models/task.dart';
import '../data/task_repository.dart';

class TaskController extends GetxController {
  final RxList<Task> _tasks = <Task>[].obs;
  List<Task> get tasks => _tasks;

  Future<void> loadTasks() async {
    final tasks = await TaskRepository().getAllTasks();
    _tasks.assignAll(tasks);
  }

  Future<void> addTask(Task task) async {
    await TaskRepository().insertTask(task);
    _tasks.add(task);
    Get.snackbar("✅ Éxito", "Tarea guardada");
  }

  Future<void> deleteTask(int id) async {
    await TaskRepository().deleteTask(id);
    _tasks.removeWhere((t) => t.id == id);
    Get.snackbar("🗑️ Eliminado", "Tarea eliminada");
  }
}
