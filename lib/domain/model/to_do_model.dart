import 'package:freezed_annotation/freezed_annotation.dart';

part 'to_do_model.freezed.dart';

@freezed
abstract class ToDoModel with _$ToDoModel {
  const factory ToDoModel({
    required String id,
    required String title,
    required String? description,
    required DateTime createdAt,
    required bool isFavorite,
    required bool isDone,
  }) = _ToDoModel;
}
