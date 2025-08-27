import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist_app/model/todo_model.dart';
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
  late bool _isEditing = false;
  late bool _done;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo.title);
    _descriptionController = TextEditingController(
      text: widget.todo.description,
    );
    _priority = widget.todo.priority;
    _done = widget.todo.done;
  }

  void _saveUpdate() async {
    final provider = Provider.of<TodoStore>(context, listen: false);
    final updateTodo = Todo(
      id: widget.todo.id,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      priority: _priority,
      done: _done,
    );

    await provider.updateTodoOnscreen(updateTodo);

    setState(() {
      _isEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: widget.todo.priority.colors.withValues(alpha: .5),
        ),
        padding: EdgeInsets.only(left: 12),
        child: _isEditing
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Text Fields of Editing Todo
                  TextField(
                    controller: _titleController,
                    decoration: InputDecoration(label: Text('todo title')),
                  ),

                  //Text Fields of Todo Description
                  TextField(
                    controller: _descriptionController,
                    decoration: InputDecoration(label: Text('Description')),
                  ),

                  DropdownButton<Priority>(
                    value: _priority,
                    items: Priority.values.map((prio) {
                      return DropdownMenuItem(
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
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.red[400],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(5),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              _priority = widget.todo.priority;
                              _isEditing = false;
                            });
                          },
                          child: Text('cancel'),
                        ),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.grey[800],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(5),
                            ),
                          ),
                          onPressed: _saveUpdate,
                          child: Text('save'),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : InkWell(
                onTap: () {
                  setState(() {
                    _isEditing = true;
                  });
                },

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.todo.title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(widget.todo.description),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: widget.todo.priority.colors,
                      ),
                      padding: EdgeInsets.all(16),
                      child: Text(widget.todo.priority.prioritylevel),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
