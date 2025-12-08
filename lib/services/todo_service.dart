import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todolist_app/models/todo_model.dart';

class TodoService {
  static final ref = FirebaseFirestore.instance
      .collection('todolist')
      .withConverter(
        fromFirestore: Todo.fromFirebaseStore,
        toFirestore: (Todo todo, _) => todo.toFirebaseStore(),
      );

  //to firebaseStore
  static Future<void> toStore(Todo todo) async {
    await ref.doc(todo.id).set(todo);
  }

  //fetch from store
  static Future<QuerySnapshot<Todo>> fetchFromStore() {
    return ref.get();
  }

  //Update todo in the store
  static Future<void> updateStore(Todo todo) async {
    final newtodo = {
      // "id": todo.id,
      "title": todo.title,
      "description": todo.description,
      "priority": todo.priority.prio,
      "done": todo.done,
    };

    await ref.doc(todo.id).update(newtodo);
  }

  //delete todo
  static Future<void> deleteTodoStore(Todo todo) async {
    await ref.doc(todo.id).delete();
  }
}
