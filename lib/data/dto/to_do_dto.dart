import 'package:freezed_annotation/freezed_annotation.dart';

part 'to_do_dto.freezed.dart';
part 'to_do_dto.g.dart';

@freezed
abstract class ToDoDto with _$ToDoDto {
  const factory ToDoDto({
    required String id,
    required String title,
    required String? description,
    required DateTime created_at,
    required bool is_favorite,
    required bool is_done,
  }) = _ToDoDto;

  factory ToDoDto.fromJson(Map<String, Object?> json) =>
      _$ToDoDtoFromJson(json);
}
