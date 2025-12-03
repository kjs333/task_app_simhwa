import 'package:task_app_simhwa/data/dto/to_do_dto.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';

class TodoMapper {
  static ToDoModel toDomain(ToDoDto dto) => ToDoModel(
    id: dto.id,
    title: dto.title,
    description: dto.description,
    createdAt: dto.created_at,
    isFavorite: dto.is_favorite,
    isDone: dto.is_done,
  );

  static ToDoDto toDto(ToDoModel model) => ToDoDto(
    id: model.id,
    title: model.title,
    description: model.description,
    created_at: model.createdAt,
    is_favorite: model.isFavorite,
    is_done: model.isDone,
  );
}
