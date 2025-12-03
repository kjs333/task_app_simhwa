// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependency.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(firebaseFireStore)
const firebaseFireStoreProvider = FirebaseFireStoreProvider._();

final class FirebaseFireStoreProvider
    extends
        $FunctionalProvider<
          FirebaseFirestore,
          FirebaseFirestore,
          FirebaseFirestore
        >
    with $Provider<FirebaseFirestore> {
  const FirebaseFireStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseFireStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseFireStoreHash();

  @$internal
  @override
  $ProviderElement<FirebaseFirestore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FirebaseFirestore create(Ref ref) {
    return firebaseFireStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseFirestore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseFirestore>(value),
    );
  }
}

String _$firebaseFireStoreHash() => r'dd5d0c32bf6f509573102ab2f09b5d7582409caa';

@ProviderFor(todoRepository)
const todoRepositoryProvider = TodoRepositoryProvider._();

final class TodoRepositoryProvider
    extends $FunctionalProvider<TodoRepository, TodoRepository, TodoRepository>
    with $Provider<TodoRepository> {
  const TodoRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoRepositoryHash();

  @$internal
  @override
  $ProviderElement<TodoRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TodoRepository create(Ref ref) {
    return todoRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TodoRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TodoRepository>(value),
    );
  }
}

String _$todoRepositoryHash() => r'910f9302c26c6a7802d2364115279b27e5d07302';

@ProviderFor(toDoUseCase)
const toDoUseCaseProvider = ToDoUseCaseProvider._();

final class ToDoUseCaseProvider
    extends $FunctionalProvider<ToDoUseCase, ToDoUseCase, ToDoUseCase>
    with $Provider<ToDoUseCase> {
  const ToDoUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toDoUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toDoUseCaseHash();

  @$internal
  @override
  $ProviderElement<ToDoUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ToDoUseCase create(Ref ref) {
    return toDoUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ToDoUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ToDoUseCase>(value),
    );
  }
}

String _$toDoUseCaseHash() => r'f658fc4971300e336d62f2c3a436b07cf3fbb207';
