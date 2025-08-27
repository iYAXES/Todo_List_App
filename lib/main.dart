import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:todolist_app/screens/homescreen.dart';
import 'package:todolist_app/services/todo_store.dart';

import 'firebase_options.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  
  runApp(
    ChangeNotifierProvider(
      create: (context) => TodoStore(),
      child: MaterialApp(title: 'Todo App', home: Homescreen()),
    ),
  );
}
