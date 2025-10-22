import 'package:finflow/models/task_model.dart';
import 'package:finflow/services/task_services.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _taskcontrollor = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _taskcontrollor.dispose();
  }

  //Show dialog box
  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Add New Task"),
          content: TextField(
            controller: _taskcontrollor,
            decoration: InputDecoration(
              hintText: "Enter a task name",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                await TaskServices().addtask(_taskcontrollor.text);
                _taskcontrollor.clear();
                Navigator.of(context).pop();
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task App")),
      body: StreamBuilder(
        stream: TaskServices().getTasks(),
        builder: (context, snapshort) {
          if (snapshort.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshort.hasError) {
            return Center(child: Text("Error loading task"));
          } else if (!snapshort.hasData || snapshort.data!.isEmpty) {
            return Center(child: Text("No Task avaiable"));
          } else {
            final List<Task> tasks = snapshort.data!;
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final Task task = tasks[index];
                return Card(
                  child: ListTile(
                    title: Text(
                      task.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Created: ${task.createdAt}',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        Text(
                          'Created: ${task.updateAt}',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}
