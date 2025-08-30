import 'package:flutter/material.dart';

import '../model/todo.dart';


class TodoItem extends StatelessWidget {
  final ToDo toDo;

  const TodoItem({super.key, required this.toDo});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      child: ListTile(

        onTap: (){

          print("Clicked");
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
            decoration: (toDo.isDone ?? false) ? TextDecoration.lineThrough : null,


          ),
          

        ),
        trailing:Container(

          padding: EdgeInsets.all(0),
          margin: EdgeInsets.symmetric(vertical: 12),
          
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            
            color: Colors.red.shade400,
            borderRadius: BorderRadius.circular(5),
          ),

          child: IconButton(onPressed: (){

            print("Deleted");
          },
            icon: Icon(Icons.delete),
            iconSize: 18,
            color: Colors.white,

          ),
          
        ) ,


      ),



    );
  }
}
