part of 'websocket_cubit.dart';

abstract class WebsocketState extends Equatable {
  const WebsocketState();

  @override
  List<Object> get props => [];
}

class WebsocketInitial extends WebsocketState {}

class WebsocketConnecting extends WebsocketState {}

class WebsocketConnected extends WebsocketState {
  final WebsocketEntity websocket;

  const WebsocketConnected({required this.websocket});

  @override
  List<Object> get props => [websocket];
}

class WebsocketDisconnecting extends WebsocketState {}

class WebsocketDisconnected extends WebsocketState {}

class WebsocketError extends WebsocketState {
  final String message;

  const WebsocketError({required this.message});

  @override
  List<Object> get props => [message];
}

class MessageReceived extends WebsocketState {
  final Map<String, dynamic> message;

  const MessageReceived(this.message);

  @override
  List<Object> get props => [message];
}
