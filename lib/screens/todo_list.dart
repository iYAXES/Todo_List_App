import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:todolist_app/models/todo_model.dart';
import 'package:todolist_app/services/todo_store.dart';


class TodoList extends StatefulWidget {
  const TodoList({super.key, required this.todo});

final Todo todo;

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {

  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late Priority _priority;
  late bool _done;
  late bool _isEditing = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _titleController = TextEditingController(text: widget.todo.title);
    _descriptionController = TextEditingController(
      text: widget.todo.description,
    );
    _priority = widget.todo.priority;
    _done = widget.todo.done;
  }

  void updateTodo() async {
    //
    final newTodo = Todo(
      id: widget.todo.id,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      priority: _priority,
      done: _done,
    );
    await Provider.of<TodoStore>(
      context,
      listen: false,
    ).updateTodoScreen(newTodo);
    //
    Provider.of<TodoStore>(context, listen: false).fetchToScreen();

    //
    setState(() {
      _isEditing = false;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 5),
      child: Container(
        
        decoration: BoxDecoration(
          color: widget.todo.priority.color.withValues(alpha: .65),
          borderRadius: BorderRadius.circular(5),
        ),
        padding: EdgeInsets.only(left: 8),
        child: _isEditing
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    style: GoogleFonts.poppins(color: Colors.white),
                    controller: _titleController,
                    decoration: InputDecoration(
                      label: Text(
                        'title',
                        style: TextStyle(color: Colors.black),
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                  
                  TextField(
                    style: GoogleFonts.poppins(color: Colors.white),
                    controller: _descriptionController,
                    decoration: InputDecoration(
                      label: Text(
                        'description',
                        style: TextStyle(color: Colors.black),
                      ),
                      border: InputBorder.none,
                    ),
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    maxLines: null,
                    expands: false,

                  ),

                  DropdownButton(
                    dropdownColor: Colors.grey[800],
                    style: GoogleFonts.poppins(color: Colors.white),
                    value: _priority,
                    items: Priority.values.map((priority) {
                      return DropdownMenuItem(

                        value: priority,
                        child: Text(priority.prio),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _priority = value!;
                      });
                    },
                  ),
                  SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _isEditing = false;
                            _priority = widget.todo.priority;
                          });
                          
                        },
                        child: Text(
                          'cancel',
                          style: GoogleFonts.poppins(color: Colors.white),
                        ),
                      ),
                      TextButton(
                        onPressed: updateTodo,
                        child: Text(
                          'save',
                          style: GoogleFonts.poppins(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              )
            : InkWell(
                onTap: () {
                  setState(() {
                    _isEditing = true;
                  });
                },
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${widget.todo.title}',
                              style: GoogleFonts.kanit(
                                fontSize: 18,
                                color: Colors.grey[900],
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '${widget.todo.description}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4),
                          ],
                        ),
                      ),
                      SizedBox(width: 4),
                      Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: widget.todo.priority.color,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        padding: EdgeInsets.all(16),
                        child: Text(
                          widget.todo.priority.prio,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      )
    );
  }
}



