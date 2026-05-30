import 'dart:convert';
import 'dart:developer';
import 'package:easygo/src/core/network/dio_client.dart';
import 'package:easygo/src/core/network/failure.dart';
import 'package:easygo/src/core/url.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:easygo/src/domain/repositories/auth/registration_repo.dart';

class Registrationimpl extends RegistrationRepo {
  @override
  Future<Either<Failure, Map<String, dynamic>>> register({
    required String name,
    required String phoneNumber,
    required String passwrd,
  }) async {
    final url = "${Url.baseUrl}/${Url.register}";

    try {
      final data = jsonEncode({
        "name": name,
        "phone_number": phoneNumber,
        "password": passwrd,
      });
      final response = await DioClient.dio.post(url, data: data);
      if (response.statusCode == 200) {
        return right({});
      } else {
        return Left(Failure(message: "${response.statusMessage}"));
      }
    } on DioException catch (e) {
      log("❌ Dio error: ${e.message}");
      return left(
        Failure(
          message:
              e.response?.data?['detail']?.toString() ??
              "Something went wrong!",
        ),
      );
    } catch (e) {
      log("💥 Unexpected error: $e");
      return left(Failure(message: "$e"));
    }
  }
}
