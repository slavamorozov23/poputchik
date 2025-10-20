import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class CreateComplaint {
  final TripRepository tripRepository;

  CreateComplaint(this.tripRepository);

  Future<Either<Failure, ComplaintEntity>> execute(ComplaintEntity complaint) {
    return tripRepository.createComplaint(complaint);
  }
}
