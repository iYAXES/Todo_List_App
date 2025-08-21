import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Todo {
  final String id;
  final String title;
  final String description;
  final Priority priority;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
  });

  //Todo Details to Firestore
  Map<String, dynamic> toFiresbaseFirestore() {
    return {
      'title': title,
      'description': description,
      'priority': priority.toString(),
    };
  }

  //Processing Todo Details from FirebaseFireStore
  factory Todo.fromFirebaseStore(
    DocumentSnapshot<Map<String, dynamic>> snapshots,
    SnapshotOptions? options,
  ) {
    final data = snapshots.data()!;

    //created instance of the Class to assign the data
    Todo todos = Todo(
      id: snapshots.id,
      title: data['title'],
      description: data['description'],
      priority: Priority.values.firstWhere(
        (prio) => prio.toString() == data['priority'],
      ),
    );
    return todos;
  }
}

//Priority Model

enum Priority {
  urgent(priorityLevel: 'Urgent', color: Colors.red),
  high(priorityLevel: 'High', color: Colors.orange),
  medium(priorityLevel: 'Medium', color: Colors.amber),
  low(priorityLevel: 'Low', color: Colors.green);

  const Priority({required this.priorityLevel, required this.color});
  final String priorityLevel;
  final Color color;
}
