import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/presentation/models/tasks_model.dart';
import 'package:flutter_application_1/feature/presentation/widgets/text_widget.dart';
import 'package:flutter_application_1/statemanagement/tasks/cubit/tasks_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddTask extends StatefulWidget {
  const AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  TextEditingController taskName = TextEditingController();
  TextEditingController taskDate = TextEditingController();
  TextEditingController taskProject = TextEditingController();
  TextEditingController taskDescription = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Scaffold(
      backgroundColor: colorAccess.background,
      appBar: AppBar(
        backgroundColor:Theme.of(context).appBarTheme.backgroundColor ,
        foregroundColor: colorAccess.outline,

        title: Text(
          'Task Architect',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: colorAccess.primary,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: CircleAvatar(radius: 20, child: Image.asset('')),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create Task',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: colorAccess.onSurface,
                  fontSize: 30,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Map your next big milestone.',
                style: TextStyle(color: colorAccess.outline, fontSize: 16),
              ),
              SizedBox(height: 32),
              CustomTextField(
                filledColor: colorAccess.surfaceContainer,
                fieldName: 'Identity',
                minNumLine: 2,
                maxNumLine: 2,
                controller: taskName,
                keyboardType: TextInputType.text,
              ),
              SizedBox(height: 10),
              CustomTextField(
                filledColor:colorAccess.surfaceContainer,
                fieldName: 'Context',
                minNumLine: 4,
                maxNumLine: 4,
                controller: taskDescription,
                keyboardType: TextInputType.text,
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        fieldName: '',
                        minNumLine: 1,
                        maxNumLine: 2,
                        controller: taskDate,
                        icon: Icon(
                          Icons.date_range_outlined,
                          color: colorAccess.primary,
                        ),
                        filledColor: colorAccess.surfaceContainer,
                        keyboardType: TextInputType.datetime,
                        labelName: 'Deadline',
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        filledColor: colorAccess.surfaceContainer,
                        fieldName: '',
                        minNumLine: 1,
                        maxNumLine: 2,
                        controller: taskProject,
                        icon: Icon(
                          Icons.label_outline_rounded,
                          color: colorAccess.primary,
                        ),
                        keyboardType: TextInputType.text,
                        labelName: 'Project',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),
              BlocBuilder<TasksCubit, TasksState>(
                builder: (context, state) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorAccess.primary,
                      foregroundColor: colorAccess.onPrimary,
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(25),
                    ),
                    onPressed: () {
                        state.tasks.add(
                          TaskModel(
                            title: taskName.text,
                            descriptions: taskDescription.text,

                            projectType: taskProject.text,
                            deadLine: taskDate.text,
                          ),
                        );
                        taskName.clear();
                        taskDate.clear();
                        taskDescription.clear();
                        taskProject.clear();
                      
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle_outline_outlined),
                        SizedBox(width: 15),
                        Text(
                          'Architect Task',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      'Discard Draft',
                      style: TextStyle(
                        color: colorAccess.outline,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
