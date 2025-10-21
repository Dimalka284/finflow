import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finflow/models/task_model.dart';

class TaskServices {
  //refernces to the firestone collection

  final CollectionReference _taskcollection = FirebaseFirestore.instance
      .collection("tasks");

  //Method to add a new task to the firestore collection

  Future<void> addtask(String name) async {
    try {
      //create a new task with the name and the current time
      final task = Task(
        id: "",
        name: name,
        createdAt: DateTime.now(),
        updateAt: DateTime.now(),
        isUpdated: false,
      );

      //Convert the task to map
      final Map<String, dynamic> data = task.toJson();
      await _taskcollection.add(data);
      print("Task added");
    } catch (error) {
      print("Error adding task $error");
    }
  }

  //Method to get all the tasks form the firestore collection
  Stream<List<Task>> getTasks() {
    return _taskcollection.snapshots().map(
      (snapshot) => snapshot.docs
          .map(
            (doc) => Task.formJson(doc.data() as Map<String, dynamic>, doc.id),
          )
          .toList(),
    );
  }
}
