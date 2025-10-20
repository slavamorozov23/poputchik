import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/error/failure.dart';
import '../entities/websocket.dart';

abstract class WebsocketRepository {
  Future<Either<Failure, WebsocketEntity>> connectToSocket(String uid);
  Future<Either<Failure, void>> disconnectFromSocket(String uid);
  Future<Either<Failure, void>> sendMessage(String message);
  Stream<Either<Failure, Map<String, dynamic>>> get messageStream;
}
