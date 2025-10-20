import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class CancelDriverTripOffer {
  final TripRepository tripRepository;

  CancelDriverTripOffer(this.tripRepository);

  Future<Either<Failure, DriverTripOfferEntity>> execute(String uid) {
    return tripRepository.cancelDriveTripOffer(uid);
  }
}
