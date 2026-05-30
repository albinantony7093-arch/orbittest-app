import 'package:dartz/dartz.dart';
import 'package:easygo/src/core/network/failure.dart';

abstract class LoginRepo {
  Future<Either<Failure, Map<String, dynamic>>> login({
    required String phoneNumber,
    required String passwrd,
  });
}
