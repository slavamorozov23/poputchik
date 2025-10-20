import 'package:dartz/dartz.dart';
import 'package:poputchik/features/websocket_android/domain/entities/websocket.dart';
import 'package:poputchik/features/websocket_android/domain/repositories/websocket_repository.dart';

import '../../../../core/error/failure.dart';

class ConnectToSocket {
  final WebsocketRepository websocketRepository;

  ConnectToSocket(this.websocketRepository);

  Future<Either<Failure, WebsocketEntity>> execute(String uid) {
    return websocketRepository.connectToSocket(uid);
  }
}
