import 'package:dartz/dartz.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';
import '../../../../core/error/failure.dart';
import '../repositories/map_repository.dart';

class GetExactAddress {
  final MapRepository mapRepository;

  GetExactAddress(this.mapRepository);

  Future<Either<Failure, String>> execute(Point point) {
    return mapRepository.getExactAddress(point);
  }
}
