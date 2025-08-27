import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Todo {
  final String id;
  final String title;
  final String description;
  final bool done;
  final Priority priority;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.done,
  });

  //toFirebaseStore
  Map<String, dynamic> toFirebaseStore() {
    return {
      "title": title,
      "description": description,
      "done": done,
      "priority": priority.prioritylevel,
    };
  }

  //Process the data from FirebaseStore
  factory Todo.fromFirebaseStore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data()!;

    Todo todo = Todo(
      id: snapshot.id,
      title: data['title'],
      description: data['description'],
      priority: Priority.values.firstWhere(
        (prio) => prio.prioritylevel == data['priority'],
      ),
      done: data['done'] ?? false,
    );

    return todo;
  }
}

enum Priority {
  urgent(prioritylevel: 'Urgent', colors: Colors.red),
  high(prioritylevel: 'High', colors: Colors.amber),
  medium(prioritylevel: 'Medium', colors: Colors.orange),
  low(prioritylevel: 'Low', colors: Colors.green);

  final String prioritylevel;
  final Color colors;

  const Priority({required this.prioritylevel, required this.colors});
}
