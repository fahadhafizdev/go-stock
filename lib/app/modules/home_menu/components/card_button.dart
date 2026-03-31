import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/modules/home_menu/controllers/home_menu_controller.dart';

class CardButton extends StatelessWidget {
  const CardButton({super.key});

  @override
  Widget build(BuildContext context) {
    HomeMenuController c = Get.find();
    return FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () {
          Get.toNamed('/add-product');
        },
        backgroundColor: AppColor.mainColor,
        child: Icon(
          Icons.add,
          size: 30,
          color: AppColor.white1,
        ));
  }
}
