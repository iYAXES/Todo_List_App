import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todolist_app/model/todo.dart';

class TodoService {
  static final ref = FirebaseFirestore.instance
      .collection('todolist')
      .withConverter(
        fromFirestore: Todo.fromFirebaseStore,
        toFirestore: (Todo todo, _) => todo.toFiresbaseFirestore(),
      );

  //Adding todo Details to Store
  static Future<void> addTodoStore(Todo todo) async {
    await ref.doc(todo.id).set(todo);
  }

  //Fetch Todo details from the Store
  static Future<QuerySnapshot<Todo>> fetchFromStore() {
    return ref.get();
  }
}
