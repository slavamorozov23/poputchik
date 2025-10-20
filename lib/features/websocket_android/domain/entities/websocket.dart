// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class WebsocketEntity extends Equatable {
  final String connectionUid;
  final DateTime connectionTime;

  const WebsocketEntity({required this.connectionUid, required this.connectionTime});

  @override
  List<Object> get props => [connectionUid, connectionTime];
}
