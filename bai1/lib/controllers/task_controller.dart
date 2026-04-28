import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class TaskController {
  final CollectionReference tasks =
  FirebaseFirestore.instance.collection('tasks');

  // READ realtime
  Stream<List<Task>> getTasks() {
    return tasks
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) {
      return Task.fromFirestore(
          doc.data() as Map<String, dynamic>, doc.id);
    }).toList());
  }

  // CREATE
  Future<void> addTask(String title) async {
    await tasks.add({
      'title': title,
      'isDone': false,
      'createdAt': Timestamp.now(),
    });
  }

  // UPDATE
  Future<void> updateTask(String id, bool isDone) async {
    await tasks.doc(id).update({
      'isDone': isDone,
    });
  }

  // DELETE
  Future<void> deleteTask(String id) async {
    await tasks.doc(id).delete();
  }
}