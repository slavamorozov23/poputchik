import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:poputchik/core/error/failure.dart';
import 'package:poputchik/features/websocket_android/data/data_source/websocket_data_source.dart';
import 'package:poputchik/features/websocket_android/domain/entities/websocket.dart';

import '../../domain/repositories/websocket_repository.dart';

class WebsocketRepositoryImpl extends WebsocketRepository {
  final WebsocketDataSource websocketDataSource;
  WebsocketRepositoryImpl({required this.websocketDataSource});

  @override
  Future<Either<Failure, WebsocketEntity>> connectToSocket(String uid) async {
    try {
      final websocketModel = await websocketDataSource.connectToSocket(uid);
      return Right(websocketModel.toEntity());
    } catch (e) {
      return Left(
        ConnectionFailure(
          message: "Ошибка подключения к сокету: ${e.toString()}",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, void>> disconnectFromSocket(String uid) async {
    try {
      await websocketDataSource.disconnectFromSocket(uid);
      return const Right(null);
    } catch (e) {
      return Left(
        ConnectionFailure(
          message: "Ошибка отключения от сокета: ${e.toString()}",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage(String message) async {
    try {
      await websocketDataSource.sendMessage(message);
      return const Right(null);
    } catch (e) {
      return Left(
        MessageFailure(message: "Ошибка отправки сообщения: ${e.toString()}"),
      );
    }
  }

  @override
  Stream<Either<Failure, Map<String, dynamic>>> get messageStream {
    try {
      return websocketDataSource.messageStream
          .map<Right<Failure, Map<String, dynamic>>>(
            (message) => Right(message),
          )
          .handleError(
            (error) => Left<Failure, Map<String, dynamic>>(
              MessageFailure(
                message: "Ошибка получения сообщения: ${error.toString()}",
              ),
            ),
          );
    } catch (e) {
      return Stream.error(
        MessageFailure(
          message: "Ошибка инициализации потока сообщений: ${e.toString()}",
        ),
      );
    }
  }
}
