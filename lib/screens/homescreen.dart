import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:todolist_app/models/todo_model.dart';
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
  
  final _formKey = GlobalKey<FormState>();

  String _todoTitle = "";
  String _todoDescription = "";
  Priority _priority = Priority.low;
  bool _done = false;
  bool isloading = true;

@override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<TodoStore>(context, listen: false).fetchToScreen();
    });
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      appBar: AppBar(
        backgroundColor: Colors.grey[600],
        title: Text('Todo List', style: GoogleFonts.kanit(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Consumer<TodoStore>(
                builder: (context, value, child) {
                  if (value.isloading) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (value.todos.isEmpty) {
                    return Center(child: Text("No todos yet"));
                  }
                  return ListView.builder(
                    itemCount: value.todos.length,
                    itemBuilder: (context, index) {
                      return Dismissible(
                        key: ValueKey(value.todos[index].id),
                        onDismissed: (direction) => Provider.of<TodoStore>(
                          context,
                          listen: false,
                        ).deleteTodoScreen(value.todos[index]),
                        child: TodoList(todo: value.todos[index]),
                      );
                    },
                  );
                },
              ),
            ),

            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  TextFormField(
                    style: GoogleFonts.poppins(color: Colors.white),
                    decoration: InputDecoration(
                      label: Text(
                        'title',
                        style: GoogleFonts.kanit(color: Colors.white),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter todo title';
                      }
                      return null;
                    },
                    onSaved: (newValue) {
                      _todoTitle = newValue!;
                    },
                  ),
                  SizedBox(height: 8),
                  //DESCRIPTION
                  TextFormField(
                    style: GoogleFonts.poppins(color: Colors.white),
                    decoration: InputDecoration(
                      label: Text(
                        'description',
                        style: GoogleFonts.kanit(color: Colors.white),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter todo description';
                      }
                      return null;
                    },
                    onSaved: (newValue) {
                      _todoDescription = newValue!;
                    },
                  ),

                  SizedBox(height: 8),
                  //Priority
                  DropdownButtonFormField(
                    dropdownColor: Colors.black,
                    value: _priority, 
                    items: Priority.values.map((prio) {
                      return DropdownMenuItem(
                        
                        value: prio,
                        child: Text(
                          prio.prio,
                          style: GoogleFonts.kanit(color: Colors.white),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _priority = value!;
                      });
                    },
                  ),
                  SizedBox(height: 8),
                  //SUBMIT
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(5),
                      ),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                    
                        final newTodo = Todo(
                          id: uuid.v4(),
                          title: _todoTitle.trim(),
                          description: _todoDescription.trim(),
                          priority: _priority,
                          done: _done,
                        );

                        Provider.of<TodoStore>(
                          context,
                          listen: false,
                        ).addToScreen(newTodo);

                        _formKey.currentState!.reset();
                        setState(() {
                          _priority = Priority.low;
                        });
                      }
                    },
                    child: Text(
                      'add',
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                  ),
                ],
              ),
            )
         

          ],
        ),
      ),
    );
  }
}
