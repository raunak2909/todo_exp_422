class TodoDataModel {
  int limit;
  int skip;
  int total;
  List<TodoModel> todos;

  TodoDataModel({
    required this.limit,
    required this.skip,
    required this.total,
    required this.todos,
  });

  ///map(json) -> model
  factory TodoDataModel.fromJson(Map<String, dynamic> json){
    List<TodoModel> mTodos =[];

    /*for(int i = 0; i<mTodos.length; i++){
      mTodos.add(TodoModel.fromJson(json['todos'][i]));
    }*/

    for(Map<String, dynamic> eachTodo in json['todos']){
      mTodos.add(TodoModel.fromJson(eachTodo));
    }


    return TodoDataModel(
        limit: json['limit'],
        skip: json['skip'],
        total: json['total'],
        todos: mTodos
    );
  }
}

class TodoModel {
  int id;
  bool completed;
  String todo;
  int userId;

  TodoModel({
    required this.id,
    required this.completed,
    required this.todo,
    required this.userId,
  });

  ///map(json) -> model
  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      completed: json['completed'],
      todo: json['todo'],
      userId: json['userId'],
    );
  }
}
