import 'package:assignment/core/di/dependency_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';

class DependencyInvalidator {
  final GetIt getIt;
  DependencyInvalidator({required this.getIt});

  Future<void> invalidateAll() async {
    await getIt.reset(
      dispose: true,
    );
    await setUpDependencies();

    debugPrint('Dependencies reset successfully');
  }
}