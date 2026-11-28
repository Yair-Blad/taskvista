import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:taskvista/core/database/app_database.dart';
import 'package:taskvista/features/tasks/bloc/task_cubit.dart';

void main() {
  late Database database;
  late TaskCubit cubit;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    database = await AppDatabase.instance.database;
  });

  setUp(() async {
    await database.delete('tasks');

    cubit = TaskCubit();
    await cubit.loadTasks();
  });

  tearDown(() async {
    await cubit.close();
  });

  group('TaskCubit', () {
    test('inicia con una lista de tareas vacía', () {
      expect(cubit.state, isEmpty);
    });

    test('agrega una tarea correctamente', () async {
      await cubit.addTask('Comprar alimentos');

      expect(cubit.state.length, 1);
      expect(cubit.state.first.title, 'Comprar alimentos');
      expect(cubit.state.first.isCompleted, false);
      expect(cubit.state.first.id, isNotNull);
    });

    test('elimina espacios innecesarios al agregar una tarea', () async {
      await cubit.addTask('  Estudiar Dart  ');

      expect(cubit.state.first.title, 'Estudiar Dart');
    });

    test('marca una tarea como completada', () async {
      await cubit.addTask('Terminar proyecto');

      final task = cubit.state.first;

      await cubit.toggleTask(task);

      expect(cubit.state.first.isCompleted, true);
    });

    test('permite descompletar una tarea', () async {
      await cubit.addTask('Leer documentación');

      var task = cubit.state.first;

      await cubit.toggleTask(task);

      task = cubit.state.first;

      await cubit.toggleTask(task);

      expect(cubit.state.first.isCompleted, false);
    });

    test('elimina una tarea correctamente', () async {
      await cubit.addTask('Tarea temporal');

      final taskId = cubit.state.first.id!;

      await cubit.deleteTask(taskId);

      expect(cubit.state, isEmpty);
    });

    test('conserva las tareas al crear otro Cubit', () async {
      await cubit.addTask('Tarea persistente');

      final newCubit = TaskCubit();

      await newCubit.loadTasks();

      expect(newCubit.state.length, 1);
      expect(newCubit.state.first.title, 'Tarea persistente');

      await newCubit.close();
    });
  });
}
