import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class CompleteTrip {
  final TripRepository tripRepository;

  CompleteTrip(this.tripRepository);

  Future<Either<Failure, TripRecordEntity>> execute(String uid) {
    return tripRepository.completeTrip(uid);
  }
}
