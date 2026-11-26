import 'package:flutter/material.dart';
import 'package:todo_list/screens/login.dart';
import './screens/home.dart';
import './widgets/todo_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      //first to run
      home: LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
