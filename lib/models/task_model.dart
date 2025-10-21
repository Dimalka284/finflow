import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  String id;
  String name;
  DateTime createdAt;
  DateTime updateAt;
  bool isUpdated;

  Task({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updateAt,
    required this.isUpdated,
  });

  //Method to convert the firebase document into a dart object
  factory Task.formJson(Map<String, dynamic> doc, String id) {
    return Task(
      id: id,
      name: doc['name'],
      createdAt: (doc['createdAt'] as Timestamp).toDate(),
      updateAt: (doc['updateAt'] as Timestamp).toDate(),
      isUpdated: doc['isUpdate'],
    );
  }

  //Method to convert the task object for a firebase document
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "createdAt": createdAt,
      "updateAt": updateAt,
      "isUpdate": isUpdated,
    };
  }
}
