import 'package:flutter/material.dart';
import 'package:flutter_to_do_list/model/todo.dart';
import 'package:flutter_to_do_list/screens/todo_item.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _todoController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  final Box<ToDo> todoBox = Hive.box<ToDo>('todos');

  String searchQuery = "";

  void _addToDo() {
    String text = _todoController.text.trim();
    if (text.isNotEmpty) {
      final todo = ToDo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        toDoText: text,
      );
      todoBox.add(todo);
      _todoController.clear();
    }
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.deepPurple.shade400,
      elevation: 0,
      automaticallyImplyLeading: true, // 👈 lets Flutter show the menu icon
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end, // only show profile image
        children: [




          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: Colors.deepPurple.shade200,
                  title: const Text("About the Software Engineer."),

                  content: SingleChildScrollView(
                    child: const Text(
                      "is I am Md. Jahirul Islam Emon. I have completed BSc. In Computer Science and engineering from American International University of Bangladesh. I have been working on improving my technical skills for real-world challenges."
                    
                        "I have studied the job description, and my skills, qualities, and strengths are an excellent match for the position."
                    
                    "I want to contribute to this company using my technical skills and problem-solving ability."
                    
                       "I describe myself as motivated, adaptable, and a quick learner. I am eager to apply my skills to learn new things and grow both personally and professionally while contributing value to the company."
                    ,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text("Close"),
                    )
                  ],
                ),
              );
            },
            child: Container(
              height: 40,
              width: 40,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset("assets/Emon_cap.jpg"),
              ),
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
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            searchQuery = value.toLowerCase();
          });
        },
        decoration: const InputDecoration(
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
      drawer: SizedBox(
        width: MediaQuery.of(context).size.width * 2/3,
        child: Drawer(
          backgroundColor: Colors.deepPurple.shade200,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "About Rootx Softwares",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Rootx Softwares is a Bangladesh-based digital services company, likely operating from Faridpur, that provides a wide range of technology and creative solutions. "
                        "Their core services include web and mobile app development, custom software solutions, digital marketing, search engine optimization (SEO), as well as graphic design and video production. "
                        "The company positions itself as a one-stop provider for businesses looking to establish or strengthen their digital presence, combining technical expertise with marketing and creative support. "
                        "While their detailed portfolio and company size are not widely available online, Rootx Softwares maintains an active presence on social media, particularly Facebook, where they highlight their services and engage with potential clients.",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                searchBox(),
                const SizedBox(height: 20),
                Expanded(
                  child: ValueListenableBuilder(
                    valueListenable: todoBox.listenable(),
                    builder: (context, Box<ToDo> box, _) {
                      final todos = box.values
                          .where((todo) =>
                          todo.toDoText.toLowerCase().contains(searchQuery))
                          .toList();

                      if (todos.isEmpty) {
                        return const Center(
                          child: Text(
                            "No ToDos found!",
                            style: TextStyle(fontSize: 18),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: todos.length,
                        itemBuilder: (context, index) {
                          final todo = todos[index];
                          return TodoItem(toDo: todo);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin:
                    const EdgeInsets.only(bottom: 20, left: 20, right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _todoController,
                      decoration: const InputDecoration(
                        hintText: "Add new todo item",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 20, right: 20),
                  child: ElevatedButton(
                    onPressed: _addToDo,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      minimumSize: const Size(50, 50),
                      shape: const CircleBorder(),
                    ),
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
