class TaskModel {
  final String id;
  String title;
  bool isDone;

  TaskModel({
    required this.id,
    required this.title,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone,
    };
  }

  factory TaskModel.fromMap(Map<dynamic, dynamic> map) {
    return TaskModel(
      id: map['id'].toString(),
      title: map['title']?.toString() ?? '',
      isDone: map['isDone'] == true,
    );
  }
}