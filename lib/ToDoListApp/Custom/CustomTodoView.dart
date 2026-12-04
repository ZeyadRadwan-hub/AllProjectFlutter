import 'package:beginner_v1dot1/ToDoListApp/Provider/NewTodolistProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Customtodoview extends StatelessWidget {
  Customtodoview({super.key, required this.model});

  final List<dynamic> model;
  final TextEditingController titleCreateTask = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<Newtodolistprovider>(
      context,
      listen: false,
    );

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 36, 36, 36),
        borderRadius: BorderRadius.circular(30),
      ),
      width: double.infinity,
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: model.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    model[index]['title'],
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () async {
                          TextEditingController title = TextEditingController(
                            text: model[index]['title'],
                          );
                          await showModalBottomSheet(
                            context: context,
                            builder: (_) => Padding(
                              padding: EdgeInsets.all(20),
                              child: Column(
                                children: [
                                  TextField(
                                    controller: title,
                                    decoration: InputDecoration(
                                      hintText: 'Edit Task',
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  ElevatedButton(
                                    onPressed: () async {
                                      if (title.text.trim().isNotEmpty) {
                                        await providerObject.putTasks(
                                          id: model[index]['id'],
                                          title: title.text,
                                        );
                                      }
                                    },
                                    child: Text('Save'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.edit, color: Colors.grey),
                      ),

                      IconButton(
                        onPressed: () async {
                          await providerObject.deleteTasks(
                            id: model[index]['id'],
                          );
                        },
                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          FloatingActionButton(
            onPressed: () async {
              await showModalBottomSheet(
                context: context,
                builder: (c) => Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        controller: titleCreateTask,
                        decoration: InputDecoration(
                          hintText: 'Create New Task',
                        ),
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () async {
                          await providerObject.postTasks(
                            title: titleCreateTask.text,
                          );
                        },
                        child: Text('Save'),
                      ),
                    ],
                  ),
                ),
              );
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
