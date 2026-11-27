import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:taskvista/main.dart';
import 'package:taskvista/features/tasks/bloc/task_cubit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Inicializa SQLite para el entorno de pruebas.
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  testWidgets('TaskVista se inicia correctamente', (tester) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => TaskCubit()..loadTasks(),
        child: const TaskVistaApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Calculadora'), findsNWidgets(2));
    expect(find.text('Importe de la cuenta'), findsOneWidget);
  });
}
