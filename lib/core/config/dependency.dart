import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_app_simhwa/data/repository_impl/todo_repository_impl.dart';
import 'package:task_app_simhwa/domain/repository/to_do_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:task_app_simhwa/domain/use_case/to_do_use_case.dart';

part 'dependency.g.dart';

@riverpod
FirebaseFirestore firebaseFireStore(ref) => FirebaseFirestore.instance;

@riverpod
TodoRepository todoRepository(ref) =>
    TodoRepositoryImpl(firebase: ref.read(firebaseFireStoreProvider));

@riverpod
ToDoUseCase toDoUseCase(ref) {
  final repo = ref.read(todoRepositoryProvider);
  return ToDoUseCase(repository: repo);
}
