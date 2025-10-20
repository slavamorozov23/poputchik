import 'package:equatable/equatable.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

enum TrackedObjectType { user, driver }

class TrackedObjectLocation extends Equatable {
  final String id;
  final Point point;
  final TrackedObjectType type;
  final DateTime? timestamp;

  const TrackedObjectLocation({
    required this.id,
    required this.point,
    required this.type,
    this.timestamp,
  });

  @override
  List<Object?> get props => [id, point, type, timestamp];
}
