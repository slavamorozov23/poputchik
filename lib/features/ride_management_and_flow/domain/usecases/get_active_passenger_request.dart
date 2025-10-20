import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class GetActivePassengerRequest {
  final TripRepository tripRepository;

  GetActivePassengerRequest(this.tripRepository);

  Future<Either<Failure, PassengerTripRequestEntity>> execute() {
    return tripRepository.getActivePassengerRequest();
  }
}
