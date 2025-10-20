import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class DriverRespondsToPassengerInterest {
  final TripRepository tripRepository;

  DriverRespondsToPassengerInterest(this.tripRepository);

  Future<Either<Failure, TripRecordEntity>> execute(bool response) {
    return tripRepository.driverRespondsToPassangerInterest(response);
  }
}
