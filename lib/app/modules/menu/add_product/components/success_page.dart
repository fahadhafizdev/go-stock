import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/src/image_string.dart';
import 'package:lottie/lottie.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white5,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              80.0.height,
              LottieBuilder.asset(
                ImageString.lottieSuccessPayment,
                height: 250.h,
                repeat: false,
              ),
              24.0.height,
              Text(
                'Berhasil Tambah Product',
                style: AppFont.interBlack1
                    .copyWith(fontSize: 20.sp, fontWeight: AppFont.semiBold),
              ),
              100.0.height,
            ],
          ),
        ),
      ),
    );
  }
}
