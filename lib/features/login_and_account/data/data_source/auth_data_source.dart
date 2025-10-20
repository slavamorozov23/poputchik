import 'package:poputchik/features/login_and_account/data/models/account_model.dart';

abstract class AuthDataSource {
  Future<AccountModel> loginYandex(
    String uid,
    String name,
    String lastName,
    String phone,
  );
  Future<void> logout();
}

class AuthDataSourceImpl extends AuthDataSource {
  @override
  Future<AccountModel> loginYandex(
    String uid,
    String name,
    String lastName,
    String phone,
  ) {
    // TODO: implement loginYandex
    throw UnimplementedError();
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }
}
