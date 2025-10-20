import 'package:equatable/equatable.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

class RouteDetails extends Equatable {
  final Point startPoint;
  final Point endPoint;
  final List<Point> pathGeometry;

  const RouteDetails({
    required this.startPoint,
    required this.endPoint,
    required this.pathGeometry,
  });

  @override
  List<Object?> get props => [startPoint, endPoint, pathGeometry];
}
