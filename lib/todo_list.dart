import 'package:flutter/material.dart';
import 'package:todolist_app/model/todo.dart';

class TodoList extends StatefulWidget {
  const TodoList({required this.todo, super.key});

  final List<Todo> todo;
  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.todo.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 4),
          child: Container(
            padding: EdgeInsets.only(left: 12),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: widget.todo[index].priority.color.withValues(alpha: .5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.todo[index].title,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(widget.todo[index].description),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: widget.todo[index].priority.color,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: EdgeInsets.all(16),
                  child: Text(widget.todo[index].priority.priorityLevel),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
