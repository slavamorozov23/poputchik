import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';
import '../../../../core/error/failure.dart';

abstract class TripRepository {
  Future<Either<Failure, TripRecordEntity>> cancelConfirmedTrip(String uid);
  Future<Either<Failure, DriverTripOfferEntity>> cancelDriveTripOffer(
    String uid,
  );
  Future<Either<Failure, PassengerTripRequestEntity>> cancelPassangerRequest(
    String uid,
  );
  Future<Either<Failure, TripRecordEntity>> completeTrip(String uid);
  Future<Either<Failure, ComplaintEntity>> createComplaint(
    ComplaintEntity complaint,
  );
  Future<Either<Failure, DriverTripOfferEntity>> createDriverTripOffer(
    DriverTripOfferEntity driverTripOffer,
  );
  Future<Either<Failure, PassengerTripRequestEntity>> createPassengerRequest(
    PassengerTripRequestEntity passengerTripRequest,
  );
  Future<Either<Failure, ReviewEntity>> createReview(ReviewEntity review);
  Future<Either<Failure, TripRecordEntity>> driverRespondsToPassangerInterest(
    bool response,
  );
  Future<Either<Failure, PassengerTripRequestEntity>>
  getActivePassengerRequest();
  Future<Either<Failure, DriverTripOfferEntity>> getDriverActiveOffers();
  Future<Either<Failure, TripRecordEntity>> passengerRespondsToDriverOffer(
    bool response,
  );
  Future<Either<Failure, TripRecordEntity>> startTrip();
}
