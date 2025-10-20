import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class CreatePassengerRequest {
  final TripRepository tripRepository;

  CreatePassengerRequest(this.tripRepository);

  Future<Either<Failure, PassengerTripRequestEntity>> execute(
    PassengerTripRequestEntity req,
  ) {
    return tripRepository.createPassengerRequest(req);
  }
}
