import 'package:flutter/material.dart';
import 'package:flutter_to_do_list/model/todo.dart';

class TodoItem extends StatelessWidget {
  final ToDo toDo;

  const TodoItem({super.key, required this.toDo});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: ListTile(
        onTap: () {
          toDo.isDone = !toDo.isDone;
          toDo.save(); // Update Hive
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        tileColor: Colors.white,
        leading: Icon(
          toDo.isDone ? Icons.check_box : Icons.check_box_outline_blank,
          color: Colors.deepPurple.shade400,
        ),
        title: Text(
          toDo.toDoText,
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            decoration: toDo.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        trailing: Container(
          padding: EdgeInsets.zero,
          margin: const EdgeInsets.symmetric(vertical: 12),
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            color: Colors.red.shade400,
            borderRadius: BorderRadius.circular(5),
          ),
          child: IconButton(
            onPressed: () {
              toDo.delete(); // Delete from Hive
            },
            icon: const Icon(Icons.delete),
            iconSize: 18,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
