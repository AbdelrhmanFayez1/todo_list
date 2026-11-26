import 'package:flutter/material.dart';
import 'package:todo_list/screens/infoAbdelrhman.dart';
import 'package:todo_list/screens/login.dart';
import '../widgets/todo_item.dart';
import '../model/todo.dart';

class Home extends StatefulWidget {
  
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final todosList = ToDo.todoList();
  List<ToDo> _foundToDo = [];
  final _todoController = TextEditingController();
  
  @override
  void initState(){
    _foundToDo=todosList;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
                                        
      backgroundColor: Color(0xffeceaf1),
      appBar: _buildAppBar(),
      
      drawer: Drawer(                   //menu by Abdelrhman Adel
        child:ListView(
          children:[
             TextButton(
              onPressed: (){
                  Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Infoabdelrhman()),
                  );
              },
             child:  const Text('INFO : Abdelrhman Adel'),
            ),
            
            TextButton(
              onPressed: (){
                  Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
                  );
              },
             child:  const Text('LOG OUT'),
            ),
          ]
        )
      ),
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
             
              horizontal: 35,
              vertical: 15,
            ),
            child: Column(
              children: [
                searchBox(),
                Flexible(
           
                  child: ListView(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 50, bottom: 20),
                        child: Text(
                          "ToDo List",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
             
                      for (ToDo todo in _foundToDo.reversed)
                        ToDoItem(
                          todo: todo,
                          onToDoChanged: _handleToDoChange,
                          onDeleteItem: _deleteToDoItem,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Align(
            // remember the Dynamic "Abdelrhman Adel"
            alignment: Alignment.bottomCenter,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(bottom: 20, right: 20, left: 20),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.grey,
                          offset: Offset(0.0, 0.0),
                          blurRadius: 10.0,
                          spreadRadius: 0.0,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: _todoController,
                      decoration: InputDecoration(
                        hintText: 'Add a new todo item',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                Container(
                  //THe Add Icon "Abdelrhman Adel"
                  margin: EdgeInsets.only(bottom: 20, right: 20),
                  child: ElevatedButton(
                    onPressed: () {
                      _addToDoItem(_todoController.text);
                      //  print('Add Done'),
                    },
                    style: ElevatedButton.styleFrom(
                      iconColor: Colors.blue,
                      minimumSize: Size(60, 60),
                      elevation: 10,
                    ),
                    child: Text('+', style: TextStyle(fontSize: 40)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleToDoChange(ToDo todo) {
    //THe check line function "Abdelrhman Adel"
    setState(() {
      todo.isDone = !todo.isDone;
    });
  }

  void _deleteToDoItem(String id) {
    //THe delete function "Abdelrhman Adel"
    setState(() {
      todosList.removeWhere((item) => item.id == id);
    });
  }

  //THe ADD function "Abdelrhman Adel"
  void _addToDoItem(String toDO) {
    setState(() {
      todosList.add(
        ToDo(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          todoText: toDO,
        ),
      );
    });
    _todoController.clear();
  }
//THe Search function "Abdelrhman Adel"
void _runFilter(String enteredKeyword) {
  // Create an empty list to store the filtered results.
  List<ToDo> results = [];
  
  if (enteredKeyword.isEmpty) {
    // If the keyword is empty, show all items from the original list.
    results = todosList;
  } else {
    // Filter the list to include items whose text matches the keyword (case-insensitive).
    results = todosList
        .where((item) => item.todoText!
        .toLowerCase()
        .contains(enteredKeyword.toLowerCase()))
        .toList();
  }

  // Update the state to reflect the filtered results.
  setState(() {
    _foundToDo = results;
  });
}
  /////////////////////////////////////////SEARCH BAR //BY ABDELRHMAN ADEL///////////////////////////////////////////////////////////////////////////////////////////////////////////
  Widget searchBox() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextField(
              onChanged: (value) => _runFilter(value),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.all(0),
                prefixIcon: Icon(
                  Icons.search,
                  color: Color(0xff33322d),
                  size: 20,
                ),
                prefixIconConstraints: BoxConstraints(
                  maxHeight: 20,
                  minWidth: 25,
                ),
                border: InputBorder.none,
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  AppBar _buildAppBar() {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end,

        children: [
          Text(
                          "Home Page",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
        
          //Icon(Icons.menu, color: Color(0xff33302e), size: 30),
         /*
          Container(
            child: CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage("images/AbdelrhmanPhoto.jpg"),
            ),
          ),
*/
        ],
      ),
      backgroundColor: Color(0xffeceaf1),
    );
  }
}
