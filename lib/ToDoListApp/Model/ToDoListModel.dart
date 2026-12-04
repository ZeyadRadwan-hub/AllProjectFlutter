class Todolistmodel {
  bool status;
  String message;
  List<dynamic>? todoList;
  dynamic todo;
  Todolistmodel({
    required this.status,
    required this.message,
    this.todoList,
    this.todo,
  });

  factory Todolistmodel.fromJson(Map<String, dynamic> json) {
    return Todolistmodel(
      status: json['status'],
      message: json['message'],
      todoList: json['todoList'],
      todo: json['todo'],
    );
  }
}
