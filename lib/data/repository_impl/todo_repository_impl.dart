import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_app_simhwa/data/dto/to_do_dto.dart';
import 'package:task_app_simhwa/data/mapper/todo_mapper.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';
import 'package:task_app_simhwa/domain/repository/to_do_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final FirebaseFirestore firebase;
  TodoRepositoryImpl({required this.firebase});
  @override
  Future<bool> addToDo({required ToDoModel toDo}) async {
    try {
      final docRef = firebase.collection('todos').doc(toDo.id);
      await docRef.set(TodoMapper.toDto(toDo).toJson());
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> deleteToDo({required String id}) async {
    try {
      final docRef = firebase.collection('todos').doc(id);
      await docRef.delete();
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<(List<ToDoModel>, DocumentSnapshot?)> fetchInitial({
    required int limit,
  }) async {
    try {
      final querySnapshot = await firebase
          .collection('todos')
          .orderBy('created_at')
          .limit(limit)
          .get();

      List<ToDoModel> todoList = querySnapshot.docs
          .map((e) => TodoMapper.toDomain(ToDoDto.fromJson(e.data())))
          .toList();

      return (todoList, querySnapshot.docs.last);
    } catch (e) {
      return (<ToDoModel>[], null);
    }
  }

  @override
  Future<(List<ToDoModel>, DocumentSnapshot?)> fetchMore({
    required int limit,
    required DocumentSnapshot lastDocument,
  }) async {
    try {
      final querySnapshot = await firebase
          .collection('todos')
          .orderBy('created_at')
          .limit(limit)
          .startAfterDocument(lastDocument)
          .get();

      List<ToDoModel> todoList = querySnapshot.docs
          .map((e) => TodoMapper.toDomain(ToDoDto.fromJson(e.data())))
          .toList();

      return (todoList, querySnapshot.docs.last);
    } catch (e) {
      return (<ToDoModel>[], null);
    }
  }

  @override
  Future<bool> updateToDo({required ToDoModel toDo}) async {
    try {
      final docRef = firebase.collection('todos').doc(toDo.id);
      await docRef.update(TodoMapper.toDto(toDo).toJson());
      return true;
    } catch (e) {
      return false;
    }
  }
}
