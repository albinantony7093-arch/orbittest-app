import 'package:dartz/dartz.dart';
import 'package:easygo/src/core/network/failure.dart';

abstract class RegistrationRepo {
  Future<Either<Failure, Map<String, dynamic>>> register({
    required String name,
    required String phoneNumber,
    required String passwrd,
  });
}
