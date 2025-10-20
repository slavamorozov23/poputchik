import 'dart:async';
import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:poputchik/features/websocket_android/domain/entities/websocket.dart';
import 'package:poputchik/features/websocket_android/domain/repositories/websocket_repository.dart';
import 'package:poputchik/features/websocket_android/domain/usecases/connect_to_socket.dart';
import 'package:poputchik/features/websocket_android/domain/usecases/disconnect_from_socket.dart';
import 'package:poputchik/features/websocket_android/domain/usecases/send_message.dart';

part 'websocket_state.dart';

class WebsocketCubit extends Cubit<WebsocketState> {
  final ConnectToSocket _connectToSocket;
  final DisconnectFromSocket _disconnectFromSocket;
  final SendMessage _sendMessage;
  final WebsocketRepository _websocketRepository;
  StreamSubscription? _messageSubscription;

  WebsocketCubit({
    required ConnectToSocket connectToSocket,
    required DisconnectFromSocket disconnectFromSocket,
    required SendMessage sendMessage,
    required WebsocketRepository websocketRepository,
  }) : _connectToSocket = connectToSocket,
       _disconnectFromSocket = disconnectFromSocket,
       _sendMessage = sendMessage,
       _websocketRepository = websocketRepository,
       super(WebsocketInitial()) {
    log('WebsocketCubit initialized');
  }

  Future<void> connect(String uid) async {
    log('Connecting to WebSocket with uid: $uid');
    emit(WebsocketConnecting());
    final result = await _connectToSocket.execute(uid);
    result.fold(
      (failure) {
        log('Connection failed: ${failure.message}');
        emit(WebsocketError(message: failure.message));
      },
      (websocket) async {
        log(
          'Connected successfully, connectionUid: ${websocket.connectionUid}',
        );
        emit(WebsocketConnected(websocket: websocket));
        subscribeToMessages();
      },
    );
  }

  Future<void> disconnect(String uid) async {
    log('Disconnecting from WebSocket with uid: $uid');
    emit(WebsocketDisconnecting());
    final result = await _disconnectFromSocket.execute(uid);
    result.fold(
      (failure) {
        log('Disconnection failed: ${failure.message}');
        emit(WebsocketError(message: failure.message));
      },
      (_) {
        log('Disconnected successfully');
        emit(WebsocketDisconnected());
      },
    );
  }

  Future<void> send(String message) async {
    if (state is! WebsocketConnected) {
      log('Cannot send message: not connected');
      return;
    }
    log('Sending message: $message');
    final result = await _sendMessage.execute(message);
    result.fold(
      (failure) {
        log('Message sending failed: ${failure.message}');
        emit(WebsocketError(message: failure.message));
      },
      (_) {
        log('Message sent successfully');
      },
    );
  }

  void subscribeToMessages() {
    log('Subscribing to WebSocket messages');
    _messageSubscription?.cancel();
    _messageSubscription = _websocketRepository.messageStream.listen(
      (either) {
        either.fold(
          (failure) {
            log('Error in message stream: ${failure.message}');
            emit(WebsocketError(message: failure.message));
          },
          (message) {
            log('Received message: ${message.toString()}');
            emit(MessageReceived(message));
          },
        );
      },
      onError: (error) {
        log('Error in message stream subscription: $error');
        emit(WebsocketError(message: error.toString()));
      },
      onDone: () {
        log('WebSocket message stream closed by server');
        emit(WebsocketDisconnected());
      },
    );
  }

  @override
  Future<void> close() {
    log('Closing WebsocketCubit');
    _messageSubscription?.cancel();
    log('Message subscription cancelled');
    return super.close();
  }
}
