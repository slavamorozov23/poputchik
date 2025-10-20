import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/failure.dart';

class CreateReview {
  final TripRepository tripRepository;

  CreateReview(this.tripRepository);

  Future<Either<Failure, ReviewEntity>> execute(ReviewEntity review) {
    return tripRepository.createReview(review);
  }
}
