// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_switch.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Debug switch: makes the next load or save fail exactly once, or serves an
/// empty list. The mock API consumes the one-shot flags.

@ProviderFor(DebugSwitch)
final debugSwitchProvider = DebugSwitchProvider._();

/// Debug switch: makes the next load or save fail exactly once, or serves an
/// empty list. The mock API consumes the one-shot flags.
final class DebugSwitchProvider
    extends $NotifierProvider<DebugSwitch, DebugFlags> {
  /// Debug switch: makes the next load or save fail exactly once, or serves an
  /// empty list. The mock API consumes the one-shot flags.
  DebugSwitchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSwitchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSwitchHash();

  @$internal
  @override
  DebugSwitch create() => DebugSwitch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFlags value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFlags>(value),
    );
  }
}

String _$debugSwitchHash() => r'e7555d51a6a771366af8abd3666559f26264049a';

/// Debug switch: makes the next load or save fail exactly once, or serves an
/// empty list. The mock API consumes the one-shot flags.

abstract class _$DebugSwitch extends $Notifier<DebugFlags> {
  DebugFlags build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFlags, DebugFlags>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFlags, DebugFlags>,
              DebugFlags,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
