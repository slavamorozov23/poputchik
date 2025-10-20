import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../repositories/websocket_repository.dart';

class SendMessage {
  final WebsocketRepository repository;

  SendMessage(this.repository);

  Future<Either<Failure, void>> execute(String message) {
    return repository.sendMessage(message);
  }
}
