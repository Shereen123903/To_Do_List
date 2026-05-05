import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/presentation/models/category_model.dart';
import 'package:flutter_application_1/statemanagement/task_category/cubit/category_cubit.dart';
import 'package:flutter_application_1/statemanagement/task_category/cubit/category_state.dart';
import 'package:flutter_application_1/statemanagement/tasks/cubit/tasks_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryButton extends StatefulWidget {
  const CategoryButton({super.key});

  @override
  State<CategoryButton> createState() => _CategoryButtonState();
}

class _CategoryButtonState extends State<CategoryButton> {
  @override
  Widget build(BuildContext context) {
    final colorAccess = Theme.of(context).colorScheme;
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        return SizedBox(
          height: 57,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categoryList.length,

            itemBuilder: (context, index) {
              final category = categoryList[index];
              final isSelected = state.selectedIndex == index;
              return GestureDetector(
                onTap: () {
                  context.read<CategoryCubit>().changeCategory(index);
                },
                child: Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.all(8),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? null : colorAccess.surfaceContainer,
                    gradient: isSelected
                        ? LinearGradient(
                            colors: [
                              colorAccess.secondary,
                              colorAccess.tertiary,
                            ],
                          )
                        : null,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Text(
                    category.name,
                    style: TextStyle(
                      fontSize: 16,
                      color: isSelected
                          ? colorAccess.onPrimary
                          : colorAccess.outline,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class CategryLists extends StatefulWidget {
  const CategryLists({super.key});

  @override
  State<CategryLists> createState() => _CategryListsState();
}

class _CategryListsState extends State<CategryLists> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, categoryState) {
        final colorAccess = Theme.of(context).colorScheme;
        return BlocBuilder<TasksCubit, TasksState>(
          builder: (context, tasksState) {
            final selectedIndex = categoryState.selectedIndex;
            final filteredtask = context.read<TasksCubit>().getFilterdTask(
              selectedIndex,
            );
            return SizedBox(
              child: ListView.builder(
                itemCount: filteredtask.length,
                itemBuilder: (context, index) {
                  final task = filteredtask[index];
                  return Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 10,
                        ),

                        decoration: BoxDecoration(
                          color: colorAccess.surfaceTint,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: 4,
                              height: 50,
                              decoration: BoxDecoration(
                                color: task.completed
                                    ? colorAccess.onError
                                    : colorAccess.error,
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: ListTile(
                                title: Text(
                                  task.title,
                                  style: TextStyle(
                                    decorationColor: colorAccess.outline,
                                    decorationThickness: 2,
                                    decoration: task.completed
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    color: colorAccess.onSurface,
                                    fontSize: 20,
                                  ),
                                ),
                                leading: IconButton(
                                  onPressed: () {
                                    context.read<TasksCubit>().ToggleTask(task);
                                  },
                                  icon: task.completed
                                      ? Icon(
                                          Icons.check_circle_rounded,
                                          color: colorAccess.tertiary,
                                        )
                                      : Icon(
                                          Icons.circle_outlined,
                                          color: colorAccess.onSurfaceVariant,
                                        ),
                                ),
                                trailing: PopupMenuButton(
                                  borderRadius: BorderRadius.circular(25),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ), // 👈 البوردر
                                  ),

                                  itemBuilder: (context) => [
                                    PopupMenuItem(
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.mode_edit_rounded,
                                            color: colorAccess.primary,
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            'Edit',
                                            style: TextStyle(
                                              color: colorAccess.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    PopupMenuItem(
                                      onTap: () {
                                        context.read<TasksCubit>().deleteTask(
                                          index,
                                        );
                                      },
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.delete,
                                            color: colorAccess.error,
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            'Delete',
                                            style: TextStyle(
                                              color: colorAccess.error,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                subtitle: Row(
                                  children: [
                                    Text(
                                      '${task.projectType} .',
                                      style: TextStyle(
                                        color: colorAccess.outline,
                                        fontSize: 16,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      task.deadLine,
                                      style: TextStyle(
                                        color: colorAccess.outline,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

class CustomElevationButton extends StatelessWidget {
  const CustomElevationButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colorAccess = Theme.of(context).colorScheme;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorAccess.primary,
        foregroundColor: colorAccess.onPrimary,
        alignment: Alignment.center,
        padding: EdgeInsets.all(25),
      ),
      onPressed: () {},
      child: Row(
        children: [
          Icon(Icons.check_circle_outline_outlined),
          Text('Architect Task', style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class MenueButton extends StatelessWidget {
  const MenueButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colorAccess = Theme.of(context).colorScheme;
    return PopupMenuButton(
      itemBuilder: (context) => [
        PopupMenuItem(
          child: Row(
            children: [
              Icon(Icons.mode_edit_rounded, color: colorAccess.onError),
              Text('Edit', style: TextStyle(color: colorAccess.onError)),
            ],
          ),
        ),
        PopupMenuItem(
          child: Row(
            children: [
              Icon(Icons.delete, color: colorAccess.error),
              Text('Delete', style: TextStyle(color: colorAccess.error)),
            ],
          ),
        ),
      ],
    );
  }
}
