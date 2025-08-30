import 'package:flutter/material.dart';
import '../model/todo.dart';
import 'package:hive/hive.dart';

class TodoItem extends StatelessWidget {
  final ToDo toDo;
  final Box<ToDo> todoBox = Hive.box<ToDo>('todos');

  TodoItem({super.key, required this.toDo});

  void _editToDo(BuildContext context) {
    final TextEditingController _editController =
    TextEditingController(text: toDo.toDoText);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit ToDo"),
        content: TextField(
          controller: _editController,
          decoration: const InputDecoration(
            hintText: "Enter new todo text",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              toDo.toDoText = _editController.text;
              toDo.save(); // update in Hive
              Navigator.of(context).pop();
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: ListTile(
        onTap: () {
          // Toggle completion
          toDo.isDone = !(toDo.isDone ?? false);
          toDo.save();
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        tileColor: Colors.white,
        leading: Icon(
          (toDo.isDone ?? false)
              ? Icons.check_box
              : Icons.check_box_outline_blank,
          color: Colors.deepPurple.shade400,
        ),
        title: Text(
          toDo.toDoText ?? "",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            decoration:
            (toDo.isDone ?? false) ? TextDecoration.lineThrough : null,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Edit button
            Container(
              height: 35,
              width: 35,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade400,
                borderRadius: BorderRadius.circular(5),
              ),
              child: IconButton(
                onPressed: () => _editToDo(context),
                icon: const Icon(Icons.edit, color: Colors.white, size: 18),
              ),
            ),
            // Delete button
            Container(
              height: 35,
              width: 35,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.red.shade400,
                borderRadius: BorderRadius.circular(5),
              ),
              child: IconButton(
                onPressed: () {
                  toDo.delete(); // remove from Hive
                },
                icon: const Icon(Icons.delete, color: Colors.white, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
