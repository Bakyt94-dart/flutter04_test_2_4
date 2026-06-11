import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_02/data/service/api_service.dart';
import 'package:flutter_test_02/ui/bloc/bloc/todo_list_bloc.dart';
import 'package:flutter_test_02/ui/todo_list_page.dart';

void main() => runApp(
  BlocProvider(
    create: (context) => TodoListBloc(ApiService()),
    child: const MyApp(),
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: const TodoListPage(),
  );
}
