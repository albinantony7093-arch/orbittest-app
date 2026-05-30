import 'dart:developer';
import 'dart:io';

import 'package:easygo/src/data/repositories/auth/loginImpl.dart';
import 'package:easygo/src/data/repositories/auth/registrationImpl.dart';
import 'package:easygo/src/domain/repositories/auth/login_repo.dart';
import 'package:easygo/src/domain/repositories/auth/registration_repo.dart';
import 'package:easygo/src/presentation/screens/home/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AuthController extends GetxController {
  final RegistrationRepo _registrationRepo = Registrationimpl();
  final LoginRepo _loginRepo = Loginimpl();

  final ImagePicker _picker = ImagePicker();

  File? selectedImage;

  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final cnfpaswordctl = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool obscurePassword = true;
  bool isLoading = false;

  void togglePassword() {
    obscurePassword = !obscurePassword;
    update();
  }

  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image != null) {
        selectedImage = File(image.path);
        update();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image');
    }
  }

  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );

      if (image != null) {
        selectedImage = File(image.path);
        update();
      }

      log("image:${image?.path}");
    } catch (e) {
      Get.snackbar('Error', 'Failed to capture image');
    }
  }

  Future<void> reg() async {
    if (!formKey.currentState!.validate() ||
        passwordCtrl.text != cnfpaswordctl.text) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    isLoading = true;
    update();

    try {
      EasyLoading.show();

      final res = await _registrationRepo.register(
        name: firstNameCtrl.text + lastNameCtrl.text,
        phoneNumber: mobileCtrl.text,
        passwrd: cnfpaswordctl.text,
      );
      res.fold(
        (l) {
          Get.snackbar("failed", "failed in registration");
        },
        (R) {
          log('registration success');
          Get.back();
        },
      );
    } catch (e) {
      log("err:$e");
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading = false;
      update();
      EasyLoading.dismiss();
    }
  }

  Future<void> login() async {
    try {
      log("password:${passwordCtrl.text}");
      final res = await _loginRepo.login(
        phoneNumber: mobileCtrl.text,
        passwrd: passwordCtrl.text,
      );

      res.fold(
        (l) {
          Get.snackbar("failed", "login failed");
        },
        (R) {
          log("login success");
          Get.offAll(() => Home());
        },
      );
    } catch (e) {
      log("error in login(): $e");
    }
  }

  @override
  void onClose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    mobileCtrl.dispose();
    addressCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }
}
