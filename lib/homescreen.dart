import 'package:flutter/material.dart';
import 'package:todolist_app/model/todo.dart';
import 'package:todolist_app/services/todo_service.dart';
import 'package:todolist_app/todo_list.dart';
import 'package:uuid/uuid.dart';

var uuid = const Uuid();

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final List<Todo> todo = [];
  String _savedTodo = "";
  String _savedDescription = "";

  final _formGlobalKey = GlobalKey<FormState>();
  Priority _selectedPriority = Priority.low;

  void updateTodo() async {
    if (todo.isEmpty) {
      final snapshot = await TodoService.fetchFromStore();
      setState(() {
        for (var doc in snapshot.docs) {
          todo.add(doc.data());
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    updateTodo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: Text('Todo App'),
        centerTitle: true,
        backgroundColor: Colors.grey[400],
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            //Todo List Here
            Expanded(child: TodoList(todo: todo)),

            //Form here
            Form(
              key: _formGlobalKey,
              child: Column(
                children: [
                  TextFormField(
                    maxLength: 20,
                    decoration: InputDecoration(label: Text('Todo Title')),
                    onSaved: (value) {
                      _savedTodo = value!;
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter a todo title';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    maxLength: 40,
                    decoration: InputDecoration(label: Text('Description')),
                    onSaved: (value) {
                      _savedDescription = value!;
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty || value.length < 5) {
                        return 'Enter a description and not less than 5 letters';
                      }
                      return null;
                    },
                  ),

                  //Priority DropdownMenu
                  DropdownButtonFormField(
                    value: _selectedPriority,
                    decoration: InputDecoration(
                      label: Text('Priority of Todo'),
                    ),
                    items: Priority.values.map((prio) {
                      return DropdownMenuItem(
                        value: prio,
                        child: Text(prio.priorityLevel),
                      );
                    }).toList(),

                    onChanged: (value) {
                      _selectedPriority = value!;
                    },
                  ),
                ],
              ),
            ),

            //submitButton Here
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.grey[800],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5),
                ),
              ),
              onPressed: () async {
                if (_formGlobalKey.currentState!.validate()) {
                  _formGlobalKey.currentState!.save();

                  final newTodo = Todo(
                    id: uuid.v4(),
                    title: _savedTodo,
                    description: _savedDescription,
                    priority: _selectedPriority,
                  );

                  //Todo to Store
                  await TodoService.addTodoStore(newTodo);
                  setState(() {
                    todo.add(newTodo);
                  });

                  _formGlobalKey.currentState!.reset();
                  _selectedPriority = Priority.low;
                }
              },
              child: Text('add'),
            ),
          ],
        ),
      ),
    );
  }
}
