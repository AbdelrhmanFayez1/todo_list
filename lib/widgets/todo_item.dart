import 'package:flutter/material.dart';
import '../widgets/todo_item.dart';
import '../model/todo.dart';

class ToDoItem extends StatelessWidget {
  final ToDo todo;
  final onToDoChanged;
final onDeleteItem;
  const ToDoItem({super.key, required this.todo,required this.onToDoChanged,required this.onDeleteItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 15),
      child: ListTile(
        onTap: () {
          onToDoChanged(todo);
         // print('Clicked on Todo Item.');
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        tileColor: Colors.white,
        leading: Icon( todo.isDone ?  Icons.check_box : Icons.check_box_outline_blank, color: Color(0xff5840fb)),
        title: Text(
          todo.todoText!,
          style: TextStyle(
            fontSize: 16,
            color: Color(0xff32312c),
            decoration:
                todo.isDone
                    ? TextDecoration.lineThrough
                    : null, // if done then line throw if note then do nothing by : "Mohamed sayed"
          ),
        ),
        trailing: Container(
          padding: EdgeInsets.all(0),
          margin: EdgeInsets.symmetric(vertical: 12),
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Color(0xffdb2980),
          ),
          child: IconButton(
            onPressed: () {
              onDeleteItem(todo.id);
             // print('Clicked on delete icone.');
            },
            iconSize: 18,
            color: Colors.white,
            icon: Icon(Icons.delete),
          ),
        ),
      ),
    );
  }
}
