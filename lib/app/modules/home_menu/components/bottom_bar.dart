import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/modules/home_menu/controllers/home_menu_controller.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    HomeMenuController c = Get.find();
    return Obx(
      () => BottomAppBar(
        color: AppColor.white1,
        shape: const CircularNotchedRectangle(),
        clipBehavior: Clip.antiAlias,
        notchMargin: 8,
        elevation: 10,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              padding: const EdgeInsets.all(16),
              onPressed: () {
                c.change(0);
              },
              icon: Icon(
                Icons.home_outlined,
                size: 26,
                color: c.page.value == 0 ? AppColor.mainColor : Colors.grey,
              ),
            ),

            const SizedBox(width: 40), // space untuk FAB
            IconButton(
              padding: const EdgeInsets.all(16),
              onPressed: () {
                c.change(1);
              },
              icon: Icon(
                Icons.description_outlined,
                size: 26,
                color: c.page.value == 1 ? AppColor.mainColor : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
