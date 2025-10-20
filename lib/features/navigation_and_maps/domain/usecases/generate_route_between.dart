import 'package:dartz/dartz.dart';
import 'package:poputchik/features/navigation_and_maps/domain/entities/route_details.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';
import '../../../../core/error/failure.dart';
import '../repositories/map_repository.dart';

class GenerateRouteBetween {
  final MapRepository mapRepository;

  GenerateRouteBetween(this.mapRepository);

  Future<Either<Failure, RouteDetails>> execute(Point pointA, Point pointB) {
    return mapRepository.generateRouteBetween(pointA, pointB);
  }
}
