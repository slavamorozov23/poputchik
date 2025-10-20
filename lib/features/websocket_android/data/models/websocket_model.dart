import 'package:poputchik/features/websocket_android/domain/entities/websocket.dart';

class WebsocketModel extends WebsocketEntity {
  const WebsocketModel({
    required super.connectionUid,
    required super.connectionTime,
  });

  WebsocketEntity toEntity() => WebsocketEntity(
    connectionUid: connectionUid,
    connectionTime: connectionTime,
  );

  factory WebsocketModel.fromEntity(WebsocketEntity entity) {
    return WebsocketModel(
      connectionUid: entity.connectionUid,
      connectionTime: entity.connectionTime,
    );
  }
}
