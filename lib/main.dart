import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_to_do_list/model/todo.dart';
import 'package:flutter_to_do_list/screens/home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapter
  Hive.registerAdapter(ToDoAdapter());

  // Open Hive box
  var todoBox = await Hive.openBox<ToDo>('todos');

  // Add initial data if box is empty
  if (todoBox.isEmpty) {
    todoBox.addAll([
      ToDo(id: "01", toDoText: "Morning Exercise", isDone: true),
      ToDo(id: "02", toDoText: "Buy Groceries"),
      ToDo(id: "03", toDoText: "Check Emails"),
      ToDo(id: "04", toDoText: "Team Meeting"),
    ]);
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ToDo App',
      home: const Home(),
    );
  }
}
