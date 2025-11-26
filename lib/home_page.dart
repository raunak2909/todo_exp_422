import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:todo_exp_422/todo_model.dart';

class HomePage extends StatelessWidget {

  /// Remaining API's (6)
  /// Integrate today's task with bloc instead of FutureBuilder
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: FutureBuilder<List<TodoModel>>(
        future: getAllTodo(),
        builder: (_, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          }

          if (snap.hasData) {
            var mTodo = snap.data!;
            return mTodo.isNotEmpty
                ? ListView.builder(
                    itemCount: mTodo.length,
                    itemBuilder: (_, index) {
                      return Card(
                        child: CheckboxListTile(
                          controlAffinity: ListTileControlAffinity.leading,
                          value: mTodo[index].completed,
                          onChanged: (value) {},
                          title: Text(mTodo[index].todo),
                        ),
                      );
                    },
                  )
                : Center(child: Text('No Todos found!!'));
          }

          return Container();
        },
      ),
    );
  }

  Future<List<TodoModel>> getAllTodo() async {
    String url = "https://dummyjson.com/todos";

    var res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      var mData = jsonDecode(res.body);

      var mTodo = TodoDataModel.fromJson(mData).todos;

      return mTodo;
    } else {
      return [];
    }
  }
}
