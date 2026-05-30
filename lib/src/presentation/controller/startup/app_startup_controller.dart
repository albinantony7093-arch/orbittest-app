import 'dart:developer';

import 'package:easygo/src/data/services/storage_services/storage_services.dart';
import 'package:easygo/src/presentation/screens/auth/login.dart';
import 'package:easygo/src/presentation/screens/home/home.dart';
import 'package:get/get.dart';

class AppStartupController extends GetxController {
  RxString? token = ''.obs;

  @override
  void onInit() {
    super.onInit();
    checkTokens();
  }

  void checkTokens() async {
    try {
      token?.value = await StorageService.getAccessToken() ?? '';

      if (token?.value == '') {
        Get.offAll(() => LoginScreen());
      } else {
        Get.offAll(() => Home());
      }
    } catch (e) {
      log("Error retrieving token: $e");
    }
  }
}
