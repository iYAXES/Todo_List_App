
import 'package:flutter/material.dart';
import 'package:todolist_app/models/todo_model.dart';
import 'package:todolist_app/services/todo_service.dart';

class TodoStore extends ChangeNotifier {
  final List<Todo> _todos = [];
  bool isloading = true;

  //Usable outside the function
  List get todos => _todos;

  //Function to add to Screen
  Future<void> addToScreen(Todo todo) async {
    await TodoService.toStore(todo);
    //to screen
    _todos.add(todo);
    notifyListeners();

  }

  //Fetch data to the Screen on start
  void fetchToScreen() async {
    isloading = true;
    //notifyListeners();

    _todos.clear(); // IMPORTANT

    final snapshot = await TodoService.fetchFromStore();
    for (var doc in snapshot.docs) {
        _todos.add(doc.data());
      }
    isloading = false;
      notifyListeners();
      
    
  }

  Future<void> updateTodoScreen(Todo todo) async {
    await TodoService.updateStore(todo);

    final index = _todos.indexWhere((upda) => upda.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
    }

    notifyListeners();
  }

  //delete Todo
  Future<void> deleteTodoScreen(Todo todo) async {
    await TodoService.deleteTodoStore(todo);
    
    _todos.remove(todo);
    notifyListeners();
  }

}
