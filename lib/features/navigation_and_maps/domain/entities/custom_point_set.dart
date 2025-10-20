import 'package:equatable/equatable.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

class CustomPointSet extends Equatable {
  final String? name;
  final List<Point> points;

  const CustomPointSet({this.name, required this.points});

  @override
  List<Object?> get props => [name, points];
}
