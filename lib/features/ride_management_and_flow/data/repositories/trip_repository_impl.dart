import 'package:dartz/dartz.dart';
import 'package:poputchik/features/ride_management_and_flow/data/data.dart';
import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';

class TripRepositoryImpl extends TripRepository {
  final YandexCloudDataSource yandexCloudDataSource;
  TripRepositoryImpl({required this.yandexCloudDataSource});
  @override
  Future<Either<Failure, TripRecordEntity>> cancelConfirmedTrip(
    String uid,
  ) async {
    try {
      final trip = await yandexCloudDataSource.cancelConfirmedTrip(uid);
      return Right(trip);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, DriverTripOfferEntity>> cancelDriveTripOffer(
    String uid,
  ) async {
    try {
      final driverTripOffer = await yandexCloudDataSource.cancelDriveTripOffer(
        uid,
      );
      return Right(driverTripOffer);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, PassengerTripRequestEntity>> cancelPassangerRequest(
    String uid,
  ) async {
    try {
      final passangerTripReq = await yandexCloudDataSource
          .cancelPassangerRequest(uid);
      return Right(passangerTripReq);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, TripRecordEntity>> completeTrip(String uid) async {
    try {
      final trip = await yandexCloudDataSource.completeTrip(uid);
      return Right(trip);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, ComplaintEntity>> createComplaint(
    ComplaintEntity complaint,
  ) async {
    try {
      final complaint0 = await yandexCloudDataSource.createComplaint(
        ComplaintModel.fromEntity(complaint),
      );
      return Right(complaint0.toEntity());
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, DriverTripOfferEntity>> createDriverTripOffer(
    DriverTripOfferEntity driverTripOffer,
  ) async {
    try {
      final driverTripOffer0 = await yandexCloudDataSource
          .createDriverTripOffer(
            DriverTripOfferModel.fromEntity(driverTripOffer),
          );
      return Right(driverTripOffer0);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, PassengerTripRequestEntity>> createPassengerRequest(
    PassengerTripRequestEntity passengerTripRequest,
  ) async {
    try {
      final passengerTripReq = await yandexCloudDataSource
          .createPassengerRequest(
            PassengerTripRequestModel.fromEntity(passengerTripRequest),
          );
      return Right(passengerTripReq);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, ReviewEntity>> createReview(
    ReviewEntity review,
  ) async {
    try {
      final review0 = await yandexCloudDataSource.createReview(
        ReviewModel.fromEntity(review),
      );
      return Right(review0);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, TripRecordEntity>> driverRespondsToPassangerInterest(
    bool response,
  ) async {
    try {
      final trip = await yandexCloudDataSource
          .driverRespondsToPassangerInterest(response);
      return Right(trip);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, PassengerTripRequestEntity>>
  getActivePassengerRequest() async {
    try {
      final passengerTripReq =
          await yandexCloudDataSource.getActivePassengerRequest();
      return Right(passengerTripReq);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, DriverTripOfferEntity>> getDriverActiveOffers() async {
    try {
      final driverTripOffer =
          await yandexCloudDataSource.getDriverActiveOffers();
      return Right(driverTripOffer);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, TripRecordEntity>> passengerRespondsToDriverOffer(
    bool response,
  ) async {
    try {
      final trip = await yandexCloudDataSource.passengerRespondsToDriverOffer(
        response,
      );
      return Right(trip);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }

  @override
  Future<Either<Failure, TripRecordEntity>> startTrip() async {
    try {
      final trip = await yandexCloudDataSource.startTrip();
      return Right(trip);
    } catch (e) {
      return Left(DatabaseFailure(message: "Больше заявок не найдено"));
    }
  }
}
