import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class StartTrip {
  final TripRepository tripRepository;

  StartTrip(this.tripRepository);

  Future<Either<Failure, TripRecordEntity>> execute() {
    return tripRepository.startTrip();
  }
}
