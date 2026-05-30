import 'package:easygo/src/presentation/controller/auth/auth_controller.dart';
import 'package:easygo/src/presentation/screens/auth/reg.dart';
import 'package:easygo/src/presentation/widgets/primarybtn.dart';
import 'package:easygo/src/presentation/widgets/transpbtn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AuthController());
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              const Spacer(flex: 2),

              Center(
                child: Image.asset("assets/images/banner.png", height: 90),
              ),

              const SizedBox(height: 55),

              TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "phone",
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Color(0xff0D3B36)),
                  ),
                ),
                controller: ctrl.mobileCtrl,
              ),

              const SizedBox(height: 18),

              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Color(0xff0D3B36)),
                  ),
                ),
                controller: ctrl.passwordCtrl,
              ),

              const SizedBox(height: 26),

              PrimaryButton(
                title: "Login",
                height: 52,
                onTap: () {
                  ctrl.login();
                },
              ),

              const SizedBox(height: 14),

              TranspBtn(
                title: "Create Account",
                onTap: () {
                  Get.to(() => CreateAccountScreen());
                },
              ),

              const Spacer(flex: 3),

              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  "Powered by Easygo",
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
