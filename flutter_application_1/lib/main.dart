import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/themes/colors.dart';
import 'package:flutter_application_1/feature/presentation/screens/add_task.dart';

import 'package:flutter_application_1/feature/presentation/widgets/boutton_widget.dart';

import 'package:flutter_application_1/statemanagement/task_category/cubit/category_cubit.dart';
import 'package:flutter_application_1/statemanagement/tasks/cubit/tasks_cubit.dart';
import 'package:flutter_application_1/statemanagement/theme/cubit/dark_mode_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'feature/presentation/screens/start_screen.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CategoryCubit()),
        BlocProvider(create: (_) => TasksCubit()),
        BlocProvider(create: (_) => DarkModeCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DarkModeCubit, DarkModeState>(
      builder: (context, state) {
        return MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: state.themeMode,
          debugShowCheckedModeBanner: false,
          title: 'Task Flow',
          routes: {
            '/': (context) => StartScreen(),
            '/AddTask': (context) => AddTask(),
            '/MenueButton': (context) => MenueButton(),
          },
          initialRoute: '/',
        );
      },
    );
  }
}
