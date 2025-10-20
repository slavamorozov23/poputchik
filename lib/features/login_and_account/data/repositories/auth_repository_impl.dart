import 'package:dartz/dartz.dart';
import 'package:poputchik/core/error/failure.dart';
import 'package:poputchik/features/login_and_account/data/data_source/auth_data_source.dart';
import 'package:poputchik/features/login_and_account/domain/entities/account.dart';
import 'package:poputchik/features/login_and_account/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthDataSource authDataSource;
  AuthRepositoryImpl({required this.authDataSource});

  @override
  Future<Either<Failure, AccountEntity>> loginYandex(
    String uid,
    String name,
    String lastName,
    String phone,
  ) async {
    try {
      final accountModel = await authDataSource.loginYandex(
        uid,
        name,
        lastName,
        phone,
      );
      return Right(accountModel.toEntity());
    } catch (e) {
      return Left(DatabaseFailure(message: "Ошибка при входе через Yandex"));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await authDataSource.logout();
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(message: "Ошибка при выходе из системы"));
    }
  }
}
