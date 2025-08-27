import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist_app/model/todo_model.dart';
import 'package:todolist_app/screens/todo_list.dart';

import 'package:todolist_app/services/todo_store.dart';
import 'package:uuid/uuid.dart';

var uuid = const Uuid();

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final _formGlobalKey = GlobalKey<FormState>();

  String _todoTitle = "";
  String _todoDescription = "";
  Priority _priority = Priority.low;
  final bool _done = false;
  //

  @override
  void initState() {
    super.initState();
    Provider.of<TodoStore>(context, listen: false).getTodoOnStart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Todo App', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.grey[600],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            //Listviewbuilder of todo
            Expanded(
              child: Consumer<TodoStore>(
                builder: (context, value, child) {
                  return ListView.builder(
                    itemCount: value.todos.length,
                    itemBuilder: (context, index) {
                      return Dismissible(
                        key: ValueKey(value.todos[index].id),
                        onDismissed: (direction) {
                          Provider.of<TodoStore>(
                            context,
                            listen: false,
                          ).deleteTodoOnscreen(value.todos[index]);
                        },
                        child: TodoList(todo: value.todos[index]),
                      );
                    },
                  );
                },
              ),
            ),

            //Todo Form here
            Form(
              key: _formGlobalKey,
              child: Column(
                children: [
                  //Todo Title FormField
                  TextFormField(
                    maxLength: 20,
                    decoration: InputDecoration(label: Text('Todo title')),
                    onSaved: (newValue) {
                      _todoTitle = newValue!;
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter a todo Title";
                      }
                      return null;
                    },
                  ),
                  //Todo Description FormFiled
                  TextFormField(
                    maxLength: 40,
                    decoration: InputDecoration(label: Text('Description')),
                    onSaved: (newValue) {
                      _todoDescription = newValue!;
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty || value.length < 5) {
                        return "Enter a Description and not less than 5 letters";
                      }
                      return null;
                    },
                  ),

                  //Priority Selector
                  DropdownButtonFormField(
                    value: _priority,
                    items: Priority.values.map((prio) {
                      return DropdownMenuItem<Priority>(
                        value: prio,
                        child: Text(prio.prioritylevel),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _priority = value!;
                      });
                    },
                  ),
                ],
              ),
            ),

            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.grey[800]),
              onPressed: () async {
                if (_formGlobalKey.currentState!.validate()) {
                  _formGlobalKey.currentState!.save();

                  final addnewTodo = Todo(
                    id: uuid.v4(),
                    title: _todoTitle,
                    description: _todoDescription,
                    priority: _priority,
                    done: _done,
                  );

                  //Add to the firestore

                  //add Todo to screen
                  setState(() {
                    Provider.of<TodoStore>(
                      context,
                      listen: false,
                    ).addTodotoScreen(addnewTodo);
                  });

                  _formGlobalKey.currentState!.reset();
                  _priority = Priority.low;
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
