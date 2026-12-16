import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_switch.g.dart';

class DebugFlags {
  const DebugFlags({
    this.failNextLoad = false,
    this.failNextSave = false,
    this.serveEmpty = false,
  });

  final bool failNextLoad;
  final bool failNextSave;
  final bool serveEmpty;

  DebugFlags copyWith({
    bool? failNextLoad,
    bool? failNextSave,
    bool? serveEmpty,
  }) {
    return DebugFlags(
      failNextLoad: failNextLoad ?? this.failNextLoad,
      failNextSave: failNextSave ?? this.failNextSave,
      serveEmpty: serveEmpty ?? this.serveEmpty,
    );
  }
}

/// Debug switch: makes the next load or save fail exactly once, or serves an
/// empty list. The mock API consumes the one-shot flags.
@Riverpod(keepAlive: true)
class DebugSwitch extends _$DebugSwitch {
  @override
  DebugFlags build() => const DebugFlags();

  void setFailNextLoad(bool value) =>
      state = state.copyWith(failNextLoad: value);

  void setFailNextSave(bool value) =>
      state = state.copyWith(failNextSave: value);

  void setServeEmpty(bool value) => state = state.copyWith(serveEmpty: value);

  /// Returns true once, then resets itself.
  bool takeLoadFailure() {
    final armed = state.failNextLoad;
    if (armed) state = state.copyWith(failNextLoad: false);
    return armed;
  }

  bool takeSaveFailure() {
    final armed = state.failNextSave;
    if (armed) state = state.copyWith(failNextSave: false);
    return armed;
  }

  bool get isServingEmpty => state.serveEmpty;
}
