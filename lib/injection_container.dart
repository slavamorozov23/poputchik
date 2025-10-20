import 'package:get_it/get_it.dart';
import 'package:poputchik/features/login_and_account/data/data_source/auth_data_source.dart';
import 'package:poputchik/features/websocket_android/data/data_source/websocket_data_source.dart';
import 'package:poputchik/features/login_and_account/data/repositories/auth_repository_impl.dart';
import 'package:poputchik/features/websocket_android/data/repositories/websocket_repository_impl.dart';
import 'package:poputchik/features/login_and_account/domain/repositories/auth_repository.dart';
import 'package:poputchik/features/websocket_android/domain/repositories/websocket_repository.dart';
import 'package:poputchik/features/websocket_android/domain/usecases/connect_to_socket.dart';
import 'package:poputchik/features/websocket_android/domain/usecases/disconnect_from_socket.dart';
import 'package:poputchik/features/login_and_account/domain/usecases/login_yandex.dart';
import 'package:poputchik/features/login_and_account/domain/usecases/logout.dart';
import 'package:poputchik/features/websocket_android/domain/usecases/send_message.dart';
import 'package:poputchik/features/websocket_android/presentation/cubit/websocket/websocket_cubit.dart';
import 'package:poputchik/router.dart'; // Добавлен импорт AppRouter

final sl = GetIt.instance;

Future<void> init() async {
  // Data sources
  sl.registerLazySingleton<AuthDataSource>(() => AuthDataSourceImpl());
  sl.registerLazySingleton<WebsocketDataSource>(
    () => WebsocketDataSourceImpl(),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(authDataSource: sl()),
  );
  sl.registerLazySingleton<WebsocketRepository>(
    () => WebsocketRepositoryImpl(websocketDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginYandex(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  sl.registerLazySingleton(() => ConnectToSocket(sl()));
  sl.registerLazySingleton(() => DisconnectFromSocket(sl()));
  sl.registerLazySingleton(() => SendMessage(sl()));

  // Cubits
  sl.registerLazySingleton(
    () => WebsocketCubit(
      connectToSocket: sl(),
      disconnectFromSocket: sl(),
      sendMessage: sl(),
      websocketRepository: sl(),
    ),
  );

  // Router
  sl.registerLazySingleton(() => AppRouter()); // Регистрация AppRouter
}
