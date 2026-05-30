import 'dart:io';

import 'package:easygo/src/presentation/controller/auth/auth_controller.dart';
import 'package:easygo/src/presentation/widgets/primarybtn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: GetBuilder<AuthController>(
          builder: (controller) {
            return Form(
              key: controller.formKey,
              child: Column(
                children: [
                  /// HEADER
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(50),
                          onTap: Get.back,
                          child: Container(
                            height: 42,
                            width: 42,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              size: 18,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// BODY
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(.05),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            /// PROFILE IMAGE
                            Center(
                              child: InkWell(
                                onTap: controller.pickImageFromCamera,
                                borderRadius: BorderRadius.circular(100),
                                child: Stack(
                                  children: [
                                    Container(
                                      height: 110,
                                      width: 110,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: const Color(0xffE8F5F1),
                                        border: Border.all(
                                          color: const Color(
                                            0xff03624C,
                                          ).withOpacity(.15),
                                          width: 2,
                                        ),
                                        image: controller.selectedImage != null
                                            ? DecorationImage(
                                                image: FileImage(
                                                  controller.selectedImage!,
                                                ),
                                                fit: BoxFit.cover,
                                              )
                                            : null,
                                      ),
                                      child: controller.selectedImage == null
                                          ? const Icon(
                                              Icons.person,
                                              size: 55,
                                              color: Color(0xff03624C),
                                            )
                                          : null,
                                    ),

                                    Positioned(
                                      right: 0,
                                      bottom: 0,
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: const BoxDecoration(
                                          color: Color(0xff03624C),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.camera_alt,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            CustomTextField(
                              title: "First Name",
                              hint: "John",
                              icon: Icons.person_outline,
                              controller: controller.firstNameCtrl,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter first name";
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 16),

                            CustomTextField(
                              title: "Last Name",
                              hint: "Doe",
                              icon: Icons.person_outline,
                              controller: controller.lastNameCtrl,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter last name";
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 16),

                            CustomTextField(
                              title: "Email",
                              hint: "john@example.com",
                              icon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              controller: controller.emailCtrl,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter email";
                                }

                                if (!GetUtils.isEmail(value.trim())) {
                                  return "Enter valid email";
                                }

                                return null;
                              },
                            ),

                            const SizedBox(height: 16),

                            CustomTextField(
                              title: "Mobile Number",
                              hint: "+91 9876543210",
                              icon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              controller: controller.mobileCtrl,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter mobile number";
                                }

                                if (value.length < 10) {
                                  return "Enter valid mobile number";
                                }

                                return null;
                              },
                            ),

                            const SizedBox(height: 16),

                            CustomTextField(
                              title: "Address",
                              hint: "Enter your address",
                              icon: Icons.location_on_outlined,
                              maxLines: 3,
                              controller: controller.addressCtrl,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter address";
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 16),

                            CustomTextField(
                              title: "Password",
                              hint: "********",
                              icon: Icons.lock_outline,
                              isPassword: true,
                              controller: controller.passwordCtrl,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter password";
                                }

                                if (value.length < 6) {
                                  return "Password must be at least 6 characters";
                                }

                                return null;
                              },
                            ),

                            const SizedBox(height: 16),

                            CustomTextField(
                              title: "conf. Password",
                              hint: "********",
                              icon: Icons.lock_outline,
                              isPassword: true,
                              controller: controller.cnfpaswordctl,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter password";
                                }

                                if (value.length < 6) {
                                  return "Password must be at least 6 characters";
                                }

                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// BUTTON
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        title: controller.isLoading
                            ? "Creating Account..."
                            : "Create Account",
                        height: 55,
                        onTap: () {
                          ctrl.reg();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String title;
  final String hint;
  final IconData icon;
  final bool isPassword;
  final int maxLines;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.title,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.maxLines = 1,
    this.controller,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(
      builder: (authCtrl) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),

            const SizedBox(height: 8),

            TextFormField(
              controller: controller,
              validator: validator,
              keyboardType: keyboardType,
              obscureText: isPassword ? authCtrl.obscurePassword : false,
              maxLines: isPassword ? 1 : maxLines,
              decoration: InputDecoration(
                hintText: hint,

                prefixIcon: Icon(icon),

                suffixIcon: isPassword
                    ? IconButton(
                        onPressed: authCtrl.togglePassword,
                        icon: Icon(
                          authCtrl.obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      )
                    : null,

                filled: true,
                fillColor: const Color(0xffF8F9FB),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Color(0xff03624C),
                    width: 1.5,
                  ),
                ),

                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Colors.red),
                ),

                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Colors.red, width: 1.5),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
