import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class CreateDriverTripOffer {
  final TripRepository tripRepository;

  CreateDriverTripOffer(this.tripRepository);

  Future<Either<Failure, DriverTripOfferEntity>> execute(
    DriverTripOfferEntity offer,
  ) {
    return tripRepository.createDriverTripOffer(offer);
  }
}
