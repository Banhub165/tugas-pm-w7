import 'package:flutter/material.dart';

class TodoModel with ChangeNotifier {
  final List<String> _todos = [];

  List<String> get todos => _todos;

  void addTodo(String task) {
    if (task.isEmpty) return;
    _todos.add(task);
    notifyListeners();
  }
}
