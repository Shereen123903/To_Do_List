class TaskModel {
  
  final String title;
  final String descriptions;
 
  final String projectType;
  bool completed;
   final String deadLine;

  TaskModel({
    
    required this.title,
    required this.descriptions,
    
    required this.projectType,
    this.completed = false,required this.deadLine,
  });
}

