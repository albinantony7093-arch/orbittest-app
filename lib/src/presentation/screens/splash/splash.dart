import 'package:easygo/src/presentation/controller/startup/app_startup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AppStartupController());
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: Image.asset('assets/images/banner.png')),
    );
  }
}
