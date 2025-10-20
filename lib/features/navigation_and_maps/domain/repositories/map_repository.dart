import 'package:dartz/dartz.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';
import '../../../../core/error/failure.dart';
import '../entities/route_details.dart';

abstract class MapRepository {
  Future<Either<Failure, RouteDetails>> generateRouteBetween(
    Point pointA,
    Point pointB,
  );
  Future<Either<Failure, String>> getExactAddress(Point point);
}
