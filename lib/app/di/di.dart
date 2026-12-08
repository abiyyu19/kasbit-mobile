import 'package:get_it/get_it.dart';
import 'package:kasbit/core/database/database.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt.registerLazySingleton<AppDatabase>(AppDatabase.new);
}
