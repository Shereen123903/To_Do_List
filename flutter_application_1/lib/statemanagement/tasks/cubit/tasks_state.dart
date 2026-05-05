part of 'tasks_cubit.dart';


abstract class TasksState {
  final List<TaskModel> tasks;

  TasksState({required this.tasks});

}

final class TasksInitial extends TasksState {
  TasksInitial({required super.tasks});
}

final class TasksChange extends TasksState {
  TasksChange({required super.tasks});
}
