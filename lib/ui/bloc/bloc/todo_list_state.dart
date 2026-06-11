part of 'todo_list_bloc.dart';

class TodoListState {
  final bool isLoading;
  final String imageUrl;
  final String error;

  TodoListState({this.isLoading = false, this.imageUrl = '', this.error = ''});
}

class TodoListInitial extends TodoListState {}

class TodoListLoading extends TodoListState {}

class TodoListLoaded extends TodoListState {
  final TodoListModel image;

  TodoListLoaded(this.image);
}

class TodoListError extends TodoListState {
  final String message;

  TodoListError(this.message);
}
