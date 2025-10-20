import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class PassengerRespondsToDriverOffer {
  final TripRepository tripRepository;

  PassengerRespondsToDriverOffer(this.tripRepository);

  Future<Either<Failure, TripRecordEntity>> execute(bool response) {
    return tripRepository.passengerRespondsToDriverOffer(response);
  }
}
