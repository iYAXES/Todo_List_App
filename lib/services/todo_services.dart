import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todolist_app/model/todo_model.dart';

class TodoServices {
  static final ref = FirebaseFirestore.instance
      .collection('todolist')
      .withConverter(
        fromFirestore: Todo.fromFirebaseStore,
        toFirestore: (Todo todo, _) => todo.toFirebaseStore(),
      );

  static Future<void> addTodotoStore(Todo todo) async {
    await ref.doc(todo.id).set(todo);
  }

  static Future<QuerySnapshot<Todo>> fetchTodofromStore() {
    return ref.get();
  }

  static Future<void> updateTodoFirebase(Todo todo) async {
    await ref.doc(todo.id).update({
      //"id": todo.id,
      "title": todo.title,
      "description": todo.description,
      "priority": todo.priority.prioritylevel,
      "done": todo.done,
    });
    // final newStoreUpdate = {
    //   "id": todo.id,
    //   "title": todo.title,
    //   "description": todo.description,
    //   "priority": todo.priority.prioritylevel,
    //   "done": todo.done,
    // };
    // await FirebaseFirestore.instance
    //     .collection('todolist')
    //     .doc(todo.id)
    //     .update(newStoreUpdate);

  
  }

  static Future<void> deleteTodoForStore(Todo todo) async {
    await ref.doc(todo.id).delete();
  }
}


// if (todo.id.isEmpty) {
//       await FirebaseFirestore.instance
//           .collection('todolist')
//           .doc(todo.id)
//           .update(newStoreUpdate);
//     } else {
//       await FirebaseFirestore.instance
//           .collection('todolist')
//           .add(newStoreUpdate);
//     }