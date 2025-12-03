import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';
import 'package:task_app_simhwa/domain/repository/to_do_repository.dart';

class ToDoUseCase {
  ToDoUseCase({required this.repository});
  final TodoRepository repository;

  Future<(List<ToDoModel>, DocumentSnapshot?)> fetchInitial({
    required int limit,
  }) => repository.fetchInitial(limit: limit);

  Future<(List<ToDoModel>, DocumentSnapshot?)> fetchMore({
    required int limit,
    required DocumentSnapshot lastDocument,
  }) => repository.fetchMore(limit: limit, lastDocument: lastDocument);

  Future<bool> add({required ToDoModel toDo}) => repository.addToDo(toDo: toDo);
  Future<bool> update({required ToDoModel toDo}) =>
      repository.updateToDo(toDo: toDo);
  Future<bool> delete({required String id}) => repository.deleteToDo(id: id);
}
