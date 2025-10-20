import 'package:dartz/dartz.dart';
import 'package:poputchik/features/websocket_android/domain/repositories/websocket_repository.dart';

import '../../../../core/error/failure.dart';

class DisconnectFromSocket {
  final WebsocketRepository websocketRepository;

  DisconnectFromSocket(this.websocketRepository);

  Future<Either<Failure, void>> execute(String uid) {
    return websocketRepository.disconnectFromSocket(uid);
  }
}
