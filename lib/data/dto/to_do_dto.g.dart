// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'to_do_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ToDoDto _$ToDoDtoFromJson(Map<String, dynamic> json) => _ToDoDto(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  created_at: DateTime.parse(json['created_at'] as String),
  is_favorite: json['is_favorite'] as bool,
  is_done: json['is_done'] as bool,
);

Map<String, dynamic> _$ToDoDtoToJson(_ToDoDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'created_at': instance.created_at.toIso8601String(),
  'is_favorite': instance.is_favorite,
  'is_done': instance.is_done,
};
