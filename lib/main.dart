import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:todolist_app/homescreen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MaterialApp(title: 'Todo App', home: Homescreen()));
}
