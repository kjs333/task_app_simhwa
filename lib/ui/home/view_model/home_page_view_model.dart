import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:task_app_simhwa/core/config/dependency.dart';
import 'package:task_app_simhwa/ui/home/state/home_page_state.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';

part 'home_page_view_model.g.dart';

@riverpod
class HomePageViewModel extends _$HomePageViewModel {
  bool _isLoading = false;

  @override
  Future<HomePageState> build() async {
    final usecase = ref.watch(toDoUseCaseProvider);
    final (todoList, lastDocument) = await usecase.fetchInitial(limit: 15);
    todoList.sort(compareDate);
    return HomePageState(
      todoList: todoList,
      sortWithDate: true,
      sortWithDone: true,
      lastDocument: lastDocument,
    );
  }

  Future<void> fetchInitial() async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    final usecase = ref.read(toDoUseCaseProvider);
    final (todoList, lastDocument) = await usecase.fetchInitial(limit: 15);
    state.value!.sortWithDate
        ? todoList.sort(compareDate)
        : todoList.sort(compareStar);
    state = AsyncData(
      state.value!.copyWith(todoList: todoList, lastDocument: lastDocument),
    );
    _isLoading = false;
  }

  Future<void> fetchMore() async {
    if (_isLoading ||
        state.value == null ||
        state.value!.lastDocument == null) {
      return;
    }
    _isLoading = true;
    final usecase = ref.read(toDoUseCaseProvider);
    final (todoList, lastDocument) = await usecase.fetchMore(
      limit: 15,
      lastDocument: state.value!.lastDocument!,
    );

    final newList = [...state.value!.todoList, ...todoList];
    state.value!.sortWithDate
        ? newList.sort(compareDate)
        : newList.sort(compareStar);
    state = AsyncData(
      state.value!.copyWith(todoList: newList, lastDocument: lastDocument),
    );
    _isLoading = false;
  }

  Future<void> addTodo({required ToDoModel toDo}) async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    final usecase = ref.read(toDoUseCaseProvider);
    final oldTodoList = state.value!.todoList.toList();

    List<ToDoModel> newList = state.value!.todoList.toList();
    newList.add(toDo);
    //정렬 및 상태 변경
    toDoListSort(newList);
    final result = await usecase.add(toDo: toDo);

    //파이어베이스에서 실패시 롤백
    if (!result) {
      toDoListSort(oldTodoList);
    }
    _isLoading = false;
  }

  Future<void> updateTodo({required ToDoModel updated}) async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    final usecase = ref.read(toDoUseCaseProvider);
    final oldTodoList = state.value!.todoList.toList();
    List<ToDoModel> newList = state.value!.todoList.toList();
    final index = newList.indexWhere((e) => e.id == updated.id);
    newList[index] = updated;
    //정렬 및 상태 변경
    toDoListSort(newList);

    final result = await usecase.update(toDo: updated);

    //파이어베이스에서 실패시 롤백
    if (!result) {
      toDoListSort(oldTodoList);
    }
    _isLoading = false;
  }

  Future<void> deleteTodo({required String id}) async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    final usecase = ref.read(toDoUseCaseProvider);
    final oldTodoList = state.value!.todoList.toList();

    List<ToDoModel> newList = state.value!.todoList
        .where((todo) => todo.id != id)
        .toList();
    //정렬 및 상태 변경
    toDoListSort(newList);

    final result = await usecase.delete(id: id);
    //파이어베이스에서 실패시 롤백
    if (!result) {
      toDoListSort(oldTodoList);
    }
    _isLoading = false;
  }

  Future<void> toggleFavorite({
    required String id,
    required bool isFavorite,
  }) async {
    if (_isLoading) {
      return;
    }
    final toDo = state.value!.todoList.firstWhere((e) => e.id == id);
    final updated = toDo.copyWith(isFavorite: isFavorite);
    await updateTodo(updated: updated);
  }

  Future<void> toggleDone({required String id, required bool isDone}) async {
    if (_isLoading) {
      return;
    }
    final toDo = state.value!.todoList.firstWhere((e) => e.id == id);
    final updated = toDo.copyWith(isDone: isDone);
    await updateTodo(updated: updated);
  }

  void toDoListSort([List<ToDoModel>? newList]) {
    newList ??= state.value!.todoList.toList();
    if (state.value!.sortWithDate) {
      newList.sort(compareDate);
    } else {
      newList.sort(compareStar);
    }
    state = AsyncData(state.value!.copyWith(todoList: newList));
  }

  void toggleSortWithDate() {
    if (!state.value!.sortWithDate && !_isLoading) {
      _isLoading = true;
      state = AsyncData(state.value!.copyWith(sortWithDate: true));
      toDoListSort();
      _isLoading = false;
    }
  }

  void toggleSortWithStar() {
    if (state.value!.sortWithDate && !_isLoading) {
      _isLoading = true;
      state = AsyncData(state.value!.copyWith(sortWithDate: false));
      toDoListSort();
      _isLoading = false;
    }
  }

  void toggleSortWithDone() {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    final old = state.value!.sortWithDone;
    state = AsyncData(state.value!.copyWith(sortWithDone: !old));
    _isLoading = false;
  }

  int compareDate(ToDoModel a, ToDoModel b) =>
      a.createdAt.compareTo(b.createdAt);
  int compareStar(ToDoModel a, ToDoModel b) {
    if ((a.isFavorite && b.isFavorite) || (!a.isFavorite && !b.isFavorite)) {
      return compareDate(a, b);
    } else {
      return a.isFavorite ? -1 : 1;
    }
  }
}
