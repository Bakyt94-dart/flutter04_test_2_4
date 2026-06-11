class TodoListModel {
  TodoListModel({required this.message, required this.status});

  final String message;
  final String status;

  factory TodoListModel.fromJson(Map<String, dynamic> json) {
    return TodoListModel(message: json['message'], status: json['status']);
  }
}
