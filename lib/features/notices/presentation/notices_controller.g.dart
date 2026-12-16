// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';


@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticeBoard> {
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'04490f16443d6400b0f418e70522f06e39d06445';

abstract class _$NoticesController extends $AsyncNotifier<NoticeBoard> {
  FutureOr<NoticeBoard> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<NoticeBoard>, NoticeBoard>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeBoard>, NoticeBoard>,
              AsyncValue<NoticeBoard>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
