import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../models/task.dart';

class TaskCubit extends Cubit<List<Task>> {
  TaskCubit() : super([]);

  final AppDatabase _database = AppDatabase.instance;

  Future<void> loadTasks() async {
    final tasks = await _database.getTasks();
    emit(tasks);
  }

  Future<void> addTask(String title) async {
    final task = Task(title: title.trim());

    await _database.insertTask(task);
    await loadTasks();
  }

  Future<void> toggleTask(Task task) async {
    final updatedTask = Task(
      id: task.id,
      title: task.title,
      isCompleted: !task.isCompleted,
    );

    await _database.updateTask(updatedTask);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await _database.deleteTask(id);
    await loadTasks();
  }
}
