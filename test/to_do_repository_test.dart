import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_app_simhwa/data/repository_impl/todo_repository_impl.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';

void main() async {
  late TodoRepositoryImpl todoRepositoryImpl;
  late FakeFirebaseFirestore firebase;
  group('repository test', () {
    setUp(() async {
      print("-----------------------------------------------------");
      print("setUp: FakeFirebaseFirestore 초기화");
      firebase = FakeFirebaseFirestore();
      todoRepositoryImpl = TodoRepositoryImpl(firebase: firebase);
    });
    tearDown(() async {
      final snapshot = await firebase.collection('todos').get();
      print("tearDown: 현재 todos 문서 수 = ${snapshot.docs.length}");

      for (final doc in snapshot.docs) {
        print("- docId=${doc.id}, data=${doc.data()}");
      }
      print("-----------------------------------------------------");
    });
    test('addToDo Test', () async {
      print("투두 추가 테스트");
      final snapshot = await firebase.collection('todos').get();
      print("1) addToDo 호출 전");
      print("- 기존 문서 수 : ${snapshot.docs.length}");

      print("2) repository.addToDo(todo) 호출");
      final result = await todoRepositoryImpl.addToDo(
        toDo: ToDoModel(
          id: 'test id',
          title: 'test title',
          description: 'test description',
          createdAt: DateTime.now(),
          isFavorite: false,
          isDone: false,
        ),
      );
      expect(result, true);

      print("3) fetchInitial() 호출로 결과 확인");
      final (todoList, lastDocument) = await todoRepositoryImpl.fetchInitial(
        limit: 15,
      );

      print("- getToDos 결과 length: ${todoList.length}");
      print(
        "- 첫 번째 todo: id=${todoList.first.id}, title=${todoList.first.title}",
      );
    });

    test('updateTodo Test', () async {
      print("투두 업데이트 테스트");
      print("1) update 호출 전 문서 1개 추가");
      final todo = ToDoModel(
        id: 'test id',
        title: 'test title',
        description: 'test description',
        createdAt: DateTime.now(),
        isFavorite: false,
        isDone: false,
      );
      final result = await todoRepositoryImpl.addToDo(toDo: todo);
      expect(result, true);

      final (todoList, lastDocument) = await todoRepositoryImpl.fetchInitial(
        limit: 15,
      );
      print("- getToDos 결과 length: ${todoList.length}");
      print(
        "- 첫 번째 todo: id=${todoList.first.id}, title=${todoList.first.title}",
      );

      print("2) repository.updateToDo(todo) 호출");
      final updateResult = await todoRepositoryImpl.updateToDo(
        toDo: todo.copyWith(
          title: "Updated title",
          description: 'updated description',
          isFavorite: true,
        ),
      );
      expect(updateResult, true);

      print("3) fetchInitial() 호출로 결과 확인");
      final (todoList2, lastDocument2) = await todoRepositoryImpl.fetchInitial(
        limit: 15,
      );

      print("- getToDos 결과 length: ${todoList2.length}");
      print(
        "- 첫 번째 todo: id=${todoList2.first.id}, title=${todoList2.first.title}",
      );
    });

    test('deleteTodo Test', () async {
      print("투두 삭제 테스트");
      print("1) delete 호출 전 문서 2개 추가");
      final todo = ToDoModel(
        id: 'test id',
        title: 'test title',
        description: 'test description',
        createdAt: DateTime.now(),
        isFavorite: false,
        isDone: false,
      );
      final todo2 = ToDoModel(
        id: 'test2 id',
        title: 'test2 title',
        description: 'test2 description',
        createdAt: DateTime.now(),
        isFavorite: false,
        isDone: false,
      );
      final result = await todoRepositoryImpl.addToDo(toDo: todo);
      final result2 = await todoRepositoryImpl.addToDo(toDo: todo2);
      expect(result, true);
      expect(result2, true);

      print("2) fetchInitial() 호출로 결과 확인");
      final (todoList, lastDocument) = await todoRepositoryImpl.fetchInitial(
        limit: 15,
      );
      print('현재 todos 문서 수=${todoList.length}');
      expect(todoList.length, 2);
      print(
        "- 첫 번째 todo: id=${todoList.first.id}, title=${todoList.first.title}",
      );

      print("3) repository.deleteToDo()로 id가 'test id'인 문서 삭제");
      final deleteResult = await todoRepositoryImpl.deleteToDo(id: 'test id');
      expect(deleteResult, true);

      print("4) fetchInitial() 호출로 결과 확인");
      final (todoList2, lastDocument2) = await todoRepositoryImpl.fetchInitial(
        limit: 15,
      );
      expect(todoList2.length, 1);
      print('현재 todos 문서 수=${todoList2.length}');

      print("- getToDos 결과 length: ${todoList2.length}");
      print(
        "- 첫 번째 todo: id=${todoList2.first.id}, title=${todoList2.first.title}",
      );
    });
  });
}
