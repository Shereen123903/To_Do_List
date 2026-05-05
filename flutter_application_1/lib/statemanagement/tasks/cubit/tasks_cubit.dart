import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/feature/presentation/models/category_model.dart';
import 'package:flutter_application_1/feature/presentation/models/tasks_model.dart';

part 'tasks_state.dart';

class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(TasksInitial(tasks: []));

  List<TaskModel> getFilterdTask(int selectedIndex) {
    final selectedCategory = categoryList[selectedIndex].id;
    final selectedTask = List<TaskModel>.from(state.tasks);
    if (selectedCategory == 0) {
      return selectedTask.toList();
    } else if (selectedCategory == 1) {
      return selectedTask.where((task) => task.completed).toList();
    } else if (selectedCategory == 2) {
      return selectedTask.where((task) => !task.completed).toList();
    } else {
      return [];
    }
  }

  void ToggleTask(TaskModel task) {
    final updateTask = state.tasks.map((t) {
      if (t == task) {
        return TaskModel(
          completed: !t.completed,
          title: t.title,
          descriptions: t.descriptions,
          projectType: t.projectType,
          deadLine: t.deadLine,
        );
      }return t;
    }).toList();

    emit(TasksChange(tasks: updateTask));
  }

  void deleteTask(int index){
    final tasks=state.tasks;
    tasks.removeAt(index);
    emit(TasksChange(tasks: tasks));
      
  }
}

