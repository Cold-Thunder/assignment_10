
import 'package:get_it/get_it.dart';

import '../storage/locale_storage_service.dart';

final GetIt getIt = GetIt.instance;

Future<void> setUpDependencies() async {

  getIt.registerLazySingleton<LocaleStorageService>(
        () => LocaleStorageService(),
  );
}
final localeStorageServices = getIt.get<LocaleStorageService>();