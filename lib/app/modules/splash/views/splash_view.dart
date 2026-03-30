import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/src/image_string.dart';

import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});
  @override
  Widget build(BuildContext context) {
    controller.initSplash();
    return Scaffold(
      backgroundColor: AppColor.mainColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              ImageString.logoApp,
              width: 90.sp,
              height: 90.sp,
              colorFilter: ColorFilter.mode(
                AppColor.white1,
                BlendMode.srcIn,
              ),
            ),
            30.0.height,
            SvgPicture.asset(
              ImageString.logoText,
              height: 18.sp,
              colorFilter: ColorFilter.mode(
                AppColor.white1,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
