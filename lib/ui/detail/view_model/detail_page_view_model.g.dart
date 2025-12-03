// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_page_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DetailPageViewModel)
const detailPageViewModelProvider = DetailPageViewModelFamily._();

final class DetailPageViewModelProvider
    extends $NotifierProvider<DetailPageViewModel, ToDoModel?> {
  const DetailPageViewModelProvider._({
    required DetailPageViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'detailPageViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$detailPageViewModelHash();

  @override
  String toString() {
    return r'detailPageViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DetailPageViewModel create() => DetailPageViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ToDoModel? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ToDoModel?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is DetailPageViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$detailPageViewModelHash() =>
    r'959f5647ba420cc65b3de49d580197536a872281';

final class DetailPageViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          DetailPageViewModel,
          ToDoModel?,
          ToDoModel?,
          ToDoModel?,
          String
        > {
  const DetailPageViewModelFamily._()
    : super(
        retry: null,
        name: r'detailPageViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DetailPageViewModelProvider call(String id) =>
      DetailPageViewModelProvider._(argument: id, from: this);

  @override
  String toString() => r'detailPageViewModelProvider';
}

abstract class _$DetailPageViewModel extends $Notifier<ToDoModel?> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  ToDoModel? build(String id);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<ToDoModel?, ToDoModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ToDoModel?, ToDoModel?>,
              ToDoModel?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
