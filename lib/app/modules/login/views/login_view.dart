import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:boomora/app/commons/all.dart';
import 'package:boomora/app/commons/get_storage_data.dart';
import 'package:boomora/app/data/common_widget/common_button.dart';
import 'package:boomora/app/data/common_widget/common_textfeild.dart';
import 'package:boomora/app/routes/app_pages.dart';
import 'package:gap/gap.dart';
import 'package:pinput/pinput.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:flutter/services.dart';
import '../controllers/login_controller.dart';
import 'package:boomora/app/commons/app_color.dart';

class LoginView extends GetView<LoginController> {
  LoginView({super.key});

  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (controller) {
        final media = MediaQuery.of(context);
        final keyboardOpen = media.viewInsets.bottom > 0;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: AppColor.navy,
            body: Column(
              children: [
                // ---------- Header ----------
                AnimatedContainer(
                  duration:  Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  height: keyboardOpen ? 120 : media.size.height * 0.32,
                  width: double.infinity,
                  decoration:  BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColor.navy, AppColor.navyLight],
                    ),
                  ),
                  child: Stack(
                    children: [
                      // soft orange glow
                      Positioned(
                        top: -70,
                        right: -60,
                        child: Container(
                          width: 220,
                          height: 220,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColor.orange.withOpacity(0.28),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -50,
                        left: -50,
                        child: Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColor.orange.withOpacity(0.15),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      SafeArea(
                        bottom: false,
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/images/app_icon_foreground.png',
                                height: keyboardOpen ? 56 : 92,
                                fit: BoxFit.contain,
                              ),
                              if (!keyboardOpen) ...[
                                const Gap(14),
                                Text(
                                  'BOOMORA',
                                  style: TextStyle(
                                    fontFamily: FontFamily.semiBold,
                                    fontSize: 24,
                                    letterSpacing: 5,
                                    color: Colors.white,
                                  ),
                                ),
                                const Gap(6),
                                Text(
                                  'POWERING POSSIBILITIES',
                                  style: TextStyle(
                                    fontFamily: FontFamily.medium,
                                    fontSize: 10.5,
                                    letterSpacing: 2.4,
                                    color: AppColor.orange,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ---------- White form card ----------
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: ClipRRect(
                      borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(30)),
                      child: ListView(
                        padding: EdgeInsets.fromLTRB(
                          24,
                          28,
                          24,
                          24 + media.padding.bottom,
                        ),
                        children: [
                          Text(
                            AppString.welcomeBack,
                            style: TextStyle(
                              fontFamily: FontFamily.bold,
                              fontSize: 26,
                              color: AppColor.navy,
                            ),
                          ),
                          const Gap(4),
                          Text(
                            AppString.pleaseLoginToContinue,
                            style: TextStyle(
                              fontFamily: FontFamily.medium,
                              fontSize: FontSize.s16,
                              color: Colors.grey.shade600,
                            ),
                          ),

                          // Employee fields
                          if (controller.isEmployee == true) ...[
                            const Gap(26),
                            CommonTextField(
                              isTitle: true,
                              controller: controller.userNameController,
                              borderRadius: 12,
                              hintText: AppString.enterUserName,
                              title: AppString.userName,
                              textInputAction: TextInputAction.next,
                            ),
                            const Gap(16),
                            CommonTextField(
                              isTitle: true,
                              controller: controller.passwordController,
                              borderRadius: 12,
                              hintText: AppString.enterPassword,
                              title: AppString.password,
                              obscureText: true,
                              textInputAction: TextInputAction.done,
                            ),
                          ],

                          // Customer field
                          if (controller.isEmployee == false) ...[
                            const Gap(26),
                            CommonTextField(
                              isTitle: true,
                              controller: controller.mobileNumberController,
                              borderRadius: 12,
                              hintText: AppString.entermobileNumber,
                              title: AppString.mobileNumber,
                              textInputAction: TextInputAction.done,
                            ),
                          ],

                          const Gap(24),
                          CommonButton(
                            btnName: AppString.login,
                            onTap: () {
                              Utils().hideKeyboard();
                              controller.validation(context);
                            },
                          ),

                          const Gap(22),
                          // Customer / Employee switch
                          GestureDetector(
                            onTap: () {
                              if (controller.isEmployee) {
                                GetStorageData.saveBoolean(
                                    GetStorageData.isCustomer, true);
                                controller.setCustomer();
                              } else {
                                GetStorageData.saveBoolean(
                                    GetStorageData.isEmployee, true);
                                controller.setEmployee();
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColor.navy.withOpacity(0.15),
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                controller.isEmployee
                                    ? "Are you a customer?"
                                    : "Are you a employee?",
                                style: TextStyle(
                                  fontFamily: FontFamily.semiBold,
                                  fontSize: 15,
                                  color: AppColor.navy,
                                ),
                              ),
                            ),
                          ),

                          if (Platform.isIOS || !kReleaseMode) ...[
                            const Gap(14),
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  constraints: BoxConstraints(
                                    maxHeight:
                                    MediaQuery.of(context).size.height,
                                    minHeight: 380,
                                  ),
                                  useSafeArea: false,
                                  isScrollControlled: true,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(20)),
                                  ),
                                  builder: (_) => tryDemoView(context),
                                );
                              },
                              child: Center(
                                child: Text(
                                  "Try Demo",
                                  style: TextStyle(
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColor.orange,
                                    color: AppColor.orange,
                                    fontFamily: FontFamily.semiBold,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ],

                          // OTP section
                          if (controller.isLogin.value) ...[
                            const Gap(22),
                            Text(
                              controller.otpMsg,
                              style: TextStyle(
                                fontFamily: FontFamily.medium,
                                fontSize: FontSize.s16,
                                color: AppColor.navy,
                              ),
                            ),
                            const Gap(14),
                            CommonTextField(
                              isTitle: true,
                              controller: controller.otpController,
                              borderRadius: 12,
                              hintText: "Enter OTP",
                              title: "OTP",
                              textInputAction: TextInputAction.done,
                              onChanged: (value) {
                                controller.otp = value;
                              },
                            ),
                            const Gap(10),
                            Row(
                              children: [
                                Icon(
                                  controller.isListeningForOtp.value
                                      ? Icons.check_circle
                                      : Icons.error,
                                  color: controller.isListeningForOtp.value
                                      ? Colors.green
                                      : Colors.grey,
                                  size: 16,
                                ),
                                const Gap(5),
                                Text(
                                  controller.isListeningForOtp.value
                                      ? "Listening for OTP messages..."
                                      : "OTP auto-fill not available",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: controller.isListeningForOtp.value
                                        ? Colors.green
                                        : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(6),
                            Text(
                              "OTP will be auto-filled when received via SMS",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            const Gap(20),
                            CommonButton(
                              btnName: "Verify OTP",
                              onTap: () {
                                if (controller.otpController.text
                                    .trim()
                                    .isNotEmpty) {
                                  controller.verifyOtp(
                                      controller.otpController.text.trim());
                                } else {
                                  Utils().showToast(
                                      message: "Please enter OTP",
                                      context: context);
                                }
                              },
                            ),
                          ],

                          if (controller.isEmployee == false) ...[
                            const Gap(6),
                            Center(
                              child: TextButton(
                                onPressed: () {
                                  Get.toNamed(Routes.SIGNUP,
                                      arguments: controller.token);
                                },
                                child: Text(
                                  "Don't have an account? Create one now.",
                                  style: TextStyle(
                                    color: AppColor.navy,
                                    fontFamily: FontFamily.semiBold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget tryDemoView(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),

      // padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [

            Center(
              child: Container(
                width: 55,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            SizedBox(height: 35),
            Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Phone Number*',
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: FontFamily.bold,
                    ),
                  ),
                  Gap(8),
                  CommonTextField(
                    prefixIconConstraints: const BoxConstraints(
                      minWidth: 0,
                      minHeight: 0,
                    ),
                    isTitle: false,
                    controller: controller.phoneNumberController,
                    borderRadius: 8,
                    textInputType: TextInputType.number,
                    maxLength: 10,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Mobile number is required';
                      } else if (value.length != 10) {
                        return 'Mobile number must be 10 digits';
                      } else if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return 'Mobile number can contain only digits';
                      }
                      return null;
                    },
                    prefix: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        '+91',
                        style: TextStyle(
                          color: Colors.indigo,
                          fontFamily: FontFamily.bold,
                        ),
                      ),
                    ),
                    hintText: 'Enter mobile number',
                  ),
                ],
              ),
            ),

            SizedBox(height: Get.height * 0.14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Obx(
                    () => Stack(
                  children: [
                    CommonButton(
                      textColor: const Color(0xFFF8F8FF),
                      btnName: "Submit",
                      onTap: controller.isLogin.value
                          ? null
                          : () async {
                        Utils().hideKeyboard();

                        if (!_formKey.currentState!.validate()) return;

                        final mobile =
                        controller.phoneNumberController.text.trim();

                        if (mobile.length != 10) {
                          Utils().showToast(
                              message: "Please enter valid mobile number",
                              context: context
                          );
                          return;
                        }

                        controller.isLogin.value = true;

                        final isSuccess =
                        await controller.tryDemoCustomerAPI(
                          context: Get.context!,
                          mobileNumber: mobile,
                        );

                        controller.isLogin.value = false;

                        if (isSuccess == true) {
                          showOtpBottomSheet(Get.context!);
                        }
                      },
                    ),

                    if (controller.isLogin.value)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  void showOtpBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height, minHeight: 350),
      isScrollControlled: true,
      useSafeArea: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => otpBottomSheetView(context),
    );
  }

  Widget otpBottomSheetView(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Drag handle
            Center(
              child: Container(
                width: 55,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),

            Text(
              "Enter OTP",
              style: TextStyle(
                fontSize: 16,
                fontFamily: FontFamily.bold,
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Center(child: _buildOtpBox(context: context,controller: controller.OtpController)),
            ),

            SizedBox(height: Get.height * 0.12),

            CommonButton(
              textColor: const Color(0xFFF8F8FF),
              btnName: "Verify OTP",
              onTap: () async {

                final enteredOtp = controller.OtpController.text.trim();

                if (enteredOtp.isEmpty) {
                  Utils().showToast(
                      message: "OTP required",
                      context: Get.context!
                  );
                  return;
                }

                if (enteredOtp.length != 5) {
                  Utils().showToast(
                      message: "Enter 5 digit OTP",
                      context: Get.context!
                  );
                  return;
                }

                if (!RegExp(r'^[0-9]{5}$').hasMatch(enteredOtp)) {
                  Utils().showToast(
                      message: "OTP must contain only digits",
                      context: Get.context!
                  );
                  return;
                }

                if (enteredOtp != controller.serverOtp.value) {
                  Utils().showToast(
                      message: "Invalid OTP. Please try again.",
                      context: Get.context!
                  );
                  return;
                }

                Utils().showToast(
                    message: "OTP verified successfully",
                    context: Get.context!

                );

                Navigator.pop(context);
                await GetStorageData.saveString(GetStorageData.role, "Customer");
                await GetStorageData.saveBoolean(GetStorageData.isCustomer, true);
                await GetStorageData.saveString(GetStorageData.isOtpVerified, "true");

                /// Redirect to HOME screen
                Get.offAllNamed(Routes.CUSTOMER_Main_VIEW);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpBox({required BuildContext context,required TextEditingController controller}) {
    final defaultPinTheme = PinTheme(
      width: 50,
      height: 55,
      textStyle: TextStyle(
        fontSize: 20,
        fontFamily: FontFamily.bold,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.indigo),
      ),
    );

    return Pinput(
      controller: controller,
      length: 5,
      keyboardType: TextInputType.number,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!
            .copyWith(border: Border.all(color: Colors.indigo, width: 2)),
      ),
      errorPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!
            .copyWith(border: Border.all(color: Colors.red)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'OTP required';
        } else if (value.length != 5) {
          return 'Enter 5 digits';
        }
        return null;
      },
    );
  }


}