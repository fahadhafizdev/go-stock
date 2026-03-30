import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/src/image_string.dart';
import 'package:get_base_code_v2/app/widgets/custom_button.dart';
import 'package:get_base_code_v2/app/widgets/custom_text_field.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    LoginController c = Get.put(LoginController());
    return Scaffold(
      backgroundColor: AppColor.white3,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              60.0.height,
              SvgPicture.asset(
                ImageString.logoApp,
                width: 50.sp,
                height: 50.sp,
                colorFilter: ColorFilter.mode(
                  AppColor.mainColor,
                  BlendMode.srcIn,
                ),
              ),
              50.0.height,
              Text(
                'Welcome to\nGo Stock',
                style: AppFont.poppinsBlack1
                    .copyWith(fontWeight: AppFont.semiBold, fontSize: 24.sp),
              ),
              30.0.height,
              inputEmail(),
              18.0.height,
              inputPassword(),
              20.0.height,
              btnLogin(),
              24.0.height,
            ],
          ),
        ),
      ),
    );
  }

  Widget inputEmail() {
    return CustomTextField(
      controller: controller.emailCtx,
      hint: 'Your Email',
      prefixIcons: const Icon(Icons.email_outlined),
    );
  }

  Widget inputPassword() {
    return CustomTextField(
      controller: controller.passwordCtx,
      hint: 'Your Password',
      isPassword: true,
      prefixIcons: const Icon(Icons.lock_outline),
    );
  }

  Widget btnLogin() {
    LoginController c = Get.find();
    return Obx(
      () => CustomButton(
        isLoading: c.isLoading.value,
        func: () {
          // c.sendOtp();
          Get.offNamed('/home-menu');
        },
        text: 'Sign In',
        btnStyle: AppButtonStyle.btnDefault,
      ),
    );
  }

  Widget loginOption() {
    return Align(
      alignment: Alignment.topRight,
      child: Text(
        'Forgot Password ?',
        style: AppFont.interGrey1.copyWith(fontSize: 13.sp),
      ),
    );
  }
}
