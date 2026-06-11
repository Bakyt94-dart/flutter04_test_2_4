import 'package:bloc/bloc.dart';
import 'package:flutter_test_02/data/model/todo_list_model.dart';
import 'package:flutter_test_02/data/service/api_service.dart';

part 'todo_list_event.dart';
part 'todo_list_state.dart';

class TodoListBloc extends Bloc<TodoListEvent, TodoListState> {
  final ApiService api;
  TodoListBloc(this.api) : super(TodoListInitial()) {
    on<TodoListEvent>((event, emit) async {
      try {
        emit(TodoListLoading());

        final todo = await api.getTodo();

        emit(TodoListLoaded(todo));
      } catch (e) {
        emit(TodoListError('Ошибка'));
      }
    });
  }
}
