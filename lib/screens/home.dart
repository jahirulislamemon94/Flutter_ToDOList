import 'package:flutter/material.dart';
import 'package:flutter_to_do_list/screens/todo_item.dart';

import '../model/todo.dart';


class Home extends StatelessWidget {
  Home({super.key});

  final todoList=  ToDo.todoList();


  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.deepPurple.shade400,
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.menu,
              color: Colors.black,
              size: 30,
            ),
          ),
          Container(
            height: 40,
            width: 40,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset("assets/Emon_cap.jpg"),
            ),
          ),
        ],
      ),
    );
  }


  Widget searchBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white60,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const TextField(
        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          prefixIcon: Icon(
            Icons.search,
            color: Colors.black,
            size: 20,
          ),
          prefixIconConstraints: BoxConstraints(
            maxHeight: 20,
            minWidth: 25,
          ),
          border: InputBorder.none,
          hintText: "Search",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          Container(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15,
                  vertical: 15
              ),
              child: Column(
                children: [
                  searchBox(),
                Expanded(
                  child: ListView(

                    children: [

                      Container(

                        margin: EdgeInsets.only(top: 50, bottom: 20),
                        child: Text("All ToDO",
                          style: TextStyle(

                              fontSize: 25,
                              fontWeight: FontWeight.w400,

                          ),
                        ),

                      ),


                      for (ToDo todoo in todoList)
                          TodoItem(toDo: todoo,),



                    ],


                  ),
                )


                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Row(

                children: [
                  Expanded(child: Container(margin: EdgeInsets.only(
                      bottom: 20,right: 20,left: 20),


                  ),


                  )

                  
                ],

            ),
            
            
          )
          

        ],
      ),
    );
  }
}
