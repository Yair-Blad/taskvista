import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'features/home_page.dart';
import 'features/tasks/bloc/task_cubit.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => TaskCubit()..loadTasks(),
      child: const TaskVistaApp(),
    ),
  );
}

class TaskVistaApp extends StatelessWidget {
  const TaskVistaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaskVista',
      theme: AppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}
