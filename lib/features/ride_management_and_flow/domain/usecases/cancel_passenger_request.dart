import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class CancelPassengerRequest {
  final TripRepository tripRepository;

  CancelPassengerRequest(this.tripRepository);

  Future<Either<Failure, PassengerTripRequestEntity>> execute(String uid) {
    return tripRepository.cancelPassangerRequest(uid);
  }
}
