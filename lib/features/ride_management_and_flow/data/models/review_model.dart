import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    required super.id,
    required super.authorId,
    required super.tripId,
    required super.rating,
    required super.creationTime,
  });

  ReviewEntity toEntity() => ReviewEntity(
    id: id,
    authorId: authorId,
    tripId: tripId,
    rating: rating,
    creationTime: creationTime,
  );

  factory ReviewModel.fromEntity(ReviewEntity entity) {
    return ReviewModel(
      id: entity.id,
      authorId: entity.authorId,
      tripId: entity.tripId,
      rating: entity.rating,
      creationTime: entity.creationTime,
    );
  }
}
