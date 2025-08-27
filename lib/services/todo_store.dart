import 'package:flutter/widgets.dart';
import 'package:todolist_app/model/todo_model.dart';
import 'package:todolist_app/services/todo_services.dart';

class TodoStore with ChangeNotifier {
  final List<Todo> _todos = [];

  List get todos => _todos;

  //Add todo to screen

  Future<void> addTodotoScreen(Todo todo) async {
    await TodoServices.addTodotoStore(todo);

    //add to ascreen
    _todos.add(todo);
    notifyListeners();
  }

  void getTodoOnStart() async {
    if (todos.isEmpty) {
      final snaphot = await TodoServices.fetchTodofromStore();
      for (var doc in snaphot.docs) {
        _todos.add(doc.data());
      }
      notifyListeners();
    }
  }

  Future<void> updateTodoOnscreen(Todo todo) async {
    await TodoServices.updateTodoFirebase(todo);
    //
    final index = _todos.indexWhere((updat) => updat.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
    }
    notifyListeners();
  }

  Future<void> deleteTodoOnscreen(Todo todo) async {
    await TodoServices.deleteTodoForStore(todo);
    _todos.remove(todo);
    notifyListeners();
  }
}
