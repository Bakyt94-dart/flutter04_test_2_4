import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_02/data/service/api_service.dart';
import 'package:flutter_test_02/ui/bloc/bloc/todo_list_bloc.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  final TodoListBloc _todoListBloc = TodoListBloc(ApiService());

  @override
  void initState() {
    _todoListBloc.add(TodoListEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TodoListBloc, TodoListState>(
        bloc: _todoListBloc,

        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error.isNotEmpty) {
            return Center(child: Text(state.error));
          }

          if (state.imageUrl.isNotEmpty) {
            return Center(child: Image.network(state.imageUrl));
          }

          return const SizedBox();
        },
      ),
    );
  }
}
