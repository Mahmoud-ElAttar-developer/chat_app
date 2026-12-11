import 'package:chat_app/features/auth/data/repos/auth_repo.dart';
import 'package:chat_app/features/chat/data/repos/chat_repo.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<AuthRepo>(() => AuthRepo());
  getIt.registerLazySingleton<ChatRepo>(() => ChatRepo());
}
