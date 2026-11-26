class ToDo {
  String? id;
  String? todoText;
  bool isDone; //the quistion mark mean thet this field can be null

  ToDo({required this.id, required this.todoText, this.isDone = false});

  //Array for todo items by : "Mohamed sayed"
  static List<ToDo> todoList() {
    return [
      ToDo(id: '01', todoText: 'Morning Gym'),
      ToDo(id: '02', todoText: 'Team Meeting', isDone: true),
     
    ];
  }
}
