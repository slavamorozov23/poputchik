import 'dart:developer';
import 'package:poputchik/features/ride_management_and_flow/data/data.dart';

abstract class YandexCloudDataSource {
  Future<TripRecordModel> cancelConfirmedTrip(String uid);
  Future<DriverTripOfferModel> cancelDriveTripOffer(String uid);
  Future<PassengerTripRequestModel> cancelPassangerRequest(String uid);
  Future<TripRecordModel> completeTrip(String uid);
  Future<ComplaintModel> createComplaint(ComplaintModel complaint);
  Future<DriverTripOfferModel> createDriverTripOffer(
    DriverTripOfferModel driverTripOffer,
  );
  Future<PassengerTripRequestModel> createPassengerRequest(
    PassengerTripRequestModel passengerTripRequest,
  );
  Future<ReviewModel> createReview(ReviewModel review);
  Future<TripRecordModel> driverRespondsToPassangerInterest(bool response);
  Future<PassengerTripRequestModel> getActivePassengerRequest();
  Future<DriverTripOfferModel> getDriverActiveOffers();
  Future<TripRecordModel> passengerRespondsToDriverOffer(bool response);
  Future<TripRecordModel> startTrip();
}

class YandexCloudDataSourceImpl extends YandexCloudDataSource {
  @override
  Future<TripRecordModel> cancelConfirmedTrip(String uid) {
    // TODO: implement cancelConfirmedTrip
    throw UnimplementedError();
  }

  @override
  Future<DriverTripOfferModel> cancelDriveTripOffer(String uid) {
    // TODO: implement cancelDriveTripOffer
    throw UnimplementedError();
  }

  @override
  Future<PassengerTripRequestModel> cancelPassangerRequest(String uid) {
    // TODO: implement cancelPassangerRequest
    throw UnimplementedError();
  }

  @override
  Future<TripRecordModel> completeTrip(String uid) {
    // TODO: implement completeTrip
    throw UnimplementedError();
  }

  @override
  Future<ComplaintModel> createComplaint(ComplaintModel complaint) {
    // TODO: implement createComplaint
    throw UnimplementedError();
  }

  @override
  Future<DriverTripOfferModel> createDriverTripOffer(
    DriverTripOfferModel driverTripOffer,
  ) {
    // TODO: implement createDriverTripOffer
    throw UnimplementedError();
  }

  @override
  Future<PassengerTripRequestModel> createPassengerRequest(
    PassengerTripRequestModel passengerTripRequest,
  ) {
    // TODO: implement createPassengerRequest
    throw UnimplementedError();
  }

  @override
  Future<ReviewModel> createReview(ReviewModel review) {
    // TODO: implement createReview
    throw UnimplementedError();
  }

  @override
  Future<TripRecordModel> driverRespondsToPassangerInterest(bool response) {
    // TODO: implement driverRespondsToPassangerInterest
    throw UnimplementedError();
  }

  @override
  Future<PassengerTripRequestModel> getActivePassengerRequest() {
    // TODO: implement getActivePassengerRequest
    throw UnimplementedError();
  }

  @override
  Future<DriverTripOfferModel> getDriverActiveOffers() {
    // TODO: implement getDriverActiveOffers
    throw UnimplementedError();
  }

  @override
  Future<TripRecordModel> passengerRespondsToDriverOffer(bool response) {
    // TODO: implement passengerRespondsToDriverOffer
    throw UnimplementedError();
  }

  @override
  Future<TripRecordModel> startTrip() {
    // TODO: implement startTrip
    throw UnimplementedError();
  }
}
