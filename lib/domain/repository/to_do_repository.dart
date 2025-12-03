import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';

abstract class TodoRepository {
  Future<bool> addToDo({required ToDoModel toDo});
  Future<bool> updateToDo({required ToDoModel toDo});
  Future<bool> deleteToDo({required String id});
  Future<(List<ToDoModel>, DocumentSnapshot?)> fetchInitial({
    required int limit,
  });
  Future<(List<ToDoModel>, DocumentSnapshot?)> fetchMore({
    required int limit,
    required DocumentSnapshot lastDocument,
  });
}
