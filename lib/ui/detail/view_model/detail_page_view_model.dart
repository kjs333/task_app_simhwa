import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';
import 'package:task_app_simhwa/ui/home/view_model/home_page_view_model.dart';

part 'detail_page_view_model.g.dart';

@riverpod
class DetailPageViewModel extends _$DetailPageViewModel {
  @override
  ToDoModel? build(String id) {
    final homestate = ref.watch(homePageViewModelProvider);
    return homestate.value?.todoList.firstWhere((t) => t.id == id);
  }
}
