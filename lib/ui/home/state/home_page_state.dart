import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';

part 'home_page_state.freezed.dart';

@freezed
abstract class HomePageState with _$HomePageState {
  const factory HomePageState({
    required List<ToDoModel> todoList,
    required bool sortWithDate,
    required bool sortWithDone,
    required DocumentSnapshot? lastDocument,
  }) = _HomePageState;
}
