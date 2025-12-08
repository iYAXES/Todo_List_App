import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Todo {
  final String? id;
  final String? title;
  final String? description;
  final Priority priority;
  final bool done;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.done,
  });

  // TO THE FIREBASE
  Map<String, dynamic> toFirebaseStore() {
    return {
      "title": title,
      "description": description,
      "priority": priority.prio,
      "done": done,
    };
  }

  //FROM THE FIRESTORE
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
        (prio) => prio.prio == data['priority'],
      ),
      done: data['done'],
    );

    return todo;
  }
}

//Priority
enum Priority {
  urgent(prio: 'urgent', color: Colors.red),
  high(prio: 'high', color: Colors.orange),
  medium(prio: 'medium', color: Colors.green),
  low(prio: 'low', color: Colors.yellow);

  final String prio;
  final Color color;

  const Priority({required this.prio, required this.color});
}
