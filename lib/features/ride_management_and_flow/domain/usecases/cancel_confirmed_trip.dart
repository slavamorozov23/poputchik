import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class CancelConfirmedTrip {
  final TripRepository tripRepository;

  CancelConfirmedTrip(this.tripRepository);

  Future<Either<Failure, TripRecordEntity>> execute(String uid) {
    return tripRepository.cancelConfirmedTrip(uid);
  }
}
