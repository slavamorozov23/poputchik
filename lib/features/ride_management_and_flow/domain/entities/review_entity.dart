import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final String id;
  final String authorId; // ID пользователя, оставившего отзыв
  final String tripId;
  final int rating; // Оценка
  final DateTime creationTime;

  const ReviewEntity({
    required this.id,
    required this.authorId,
    required this.tripId,
    required this.rating,
    required this.creationTime,
  });

  @override
  List<Object?> get props => [id, authorId, tripId, rating, creationTime];
}
