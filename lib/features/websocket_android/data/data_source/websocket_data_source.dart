import 'dart:convert';
import 'dart:developer';
import 'dart:io' show SocketException;
import 'dart:typed_data';
import 'package:web_socket_channel/io.dart';
import 'package:poputchik/features/websocket_android/data/models/websocket_model.dart';

abstract class WebsocketDataSource {
  Future<WebsocketModel> connectToSocket(String uid);
  Future<void> disconnectFromSocket(String uid);
  Future<void> sendMessage(String message);
  Stream<Map<String, dynamic>> get messageStream;
}

class WebsocketDataSourceImpl extends WebsocketDataSource {
  static const String _websocketUrl =
      'wss://d5dg66gi2oq7t90ue37d.ql6wied2.apigw.yandexcloud.net/websocket';
  IOWebSocketChannel? _channel;
  Stream<dynamic>?
  _broadcastStream; // Добавлено новое поле для широковещательного потока
  String? _currentUid;
  String? _userUid;

  @override
  Future<WebsocketModel> connectToSocket(String uid) async {
    log('Connecting to WebSocket with uid: $uid');
    if (_channel != null) {
      log('Existing connection found, closing before new connection');
      await _channel!.sink.close();
      _cleanup(); // Используем _cleanup для сброса всех полей
    }

    try {
      log('Creating new WebSocket connection to $_websocketUrl');
      _channel = IOWebSocketChannel.connect(
        Uri.parse(_websocketUrl),
        headers: {'Authorization': 'Bearer $uid'},
      );
      _broadcastStream =
          _channel!.stream
              .asBroadcastStream(); // Преобразуем в широковещательный поток сразу

      _currentUid = uid;
      log('WebSocket connection established, waiting for first message');

      final rawMessage =
          await _broadcastStream!.first; // Используем широковещательный поток
      log(
        'Received first message: $rawMessage (type: ${rawMessage.runtimeType})',
      );

      String messageString;
      try {
        if (rawMessage is Uint8List) {
          messageString = utf8.decode(rawMessage);
        } else if (rawMessage is String) {
          messageString = rawMessage;
        } else {
          throw FormatException(
            'Unsupported message type: ${rawMessage.runtimeType}',
          );
        }
      } catch (e) {
        log('Error decoding first message: $e');
        throw FormatException('Failed to decode message: $e');
      }

      log('Decoded first message: $messageString');
      final Map<String, dynamic> data = json.decode(messageString);
      final String? userUid = data['uid'];

      if (userUid == null) {
        log('UID not found in first message: $data');
        throw Exception('UID not received in the first message');
      }

      _userUid = userUid;
      log('Received UID: $userUid');

      return WebsocketModel(
        connectionUid: userUid,
        connectionTime: DateTime.now(),
      );
    } on SocketException catch (e) {
      log('SocketException during connect: $e');
      _cleanup();
      rethrow;
    } catch (e) {
      log('Generic exception during connect: $e');
      _cleanup();
      rethrow;
    }
  }

  @override
  Future<void> disconnectFromSocket(String uid) async {
    log('Disconnect called for uid: $uid');
    if (_channel != null && _currentUid == uid) {
      log('Closing WebSocket connection');
      await _channel!.sink.close();
      _cleanup();
    } else {
      log('No active connection to disconnect');
    }
  }

  @override
  Future<void> sendMessage(String message) async {
    if (_channel == null) {
      throw Exception('WebSocket is not connected');
    }
    try {
      // Попробуем отправить как есть, если это JSON
      json.decode(message);
      log('Sending JSON message: $message');
      _channel!.sink.add(message);
    } catch (e) {
      // Если не JSON, отправляем как текстовое сообщение
      log('Sending text message: $message');
      _channel!.sink.add(message);
    }
  }

  @override
  Stream<Map<String, dynamic>> get messageStream {
    if (_broadcastStream == null) {
      throw Exception('WebSocket is not connected');
    }
    return _broadcastStream!.asyncMap((rawMessage) async {
      String messageString;
      try {
        if (rawMessage is Uint8List) {
          messageString = utf8.decode(rawMessage);
        } else if (rawMessage is String) {
          messageString = rawMessage;
        } else {
          throw FormatException(
            'Unsupported message type: ${rawMessage.runtimeType}',
          );
        }
      } catch (e) {
        throw FormatException('Failed to decode message: $e');
      }

      try {
        return json.decode(messageString) as Map<String, dynamic>;
      } on FormatException {
        // Если сообщение не JSON, возвращаем его как текстовое сообщение
        return {'text': messageString};
      }
    });
  }

  void _cleanup() {
    log('Cleaning up WebSocket resources');
    _channel = null;
    _broadcastStream = null; // Сбрасываем широковещательный поток
    _currentUid = null;
    _userUid = null;
    log('Cleanup completed');
  }
}
