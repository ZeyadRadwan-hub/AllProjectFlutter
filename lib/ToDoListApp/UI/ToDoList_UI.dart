import 'package:beginner_v1dot1/ToDoListApp/Provider/ToDoListProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TodolistUi extends StatelessWidget {
  const TodolistUi({super.key});

  @override
  Widget build(BuildContext context) {
    final ProviderObject = Provider.of<Todolistprovider>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('To Do List')),
      body: Consumer<Todolistprovider>(
        builder: (context, value, child) {
          if (value.taskModel == null) {
            value.fetchdata();
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: ProviderObject.taskModel!.todoList.length,
            itemBuilder: (context, index) {},
          );
        },
      ),
    );
  }
}
