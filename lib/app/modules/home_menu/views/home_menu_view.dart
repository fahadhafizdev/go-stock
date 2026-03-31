import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/modules/menu/dashboard/views/dashboard_view.dart';
import 'package:get_base_code_v2/app/modules/menu/history_activity/views/history_activity_view.dart';

import '../controllers/home_menu_controller.dart';
import '../components/card_button.dart';
import '../components/bottom_bar.dart';

class HomeMenuView extends GetView<HomeMenuController> {
  const HomeMenuView({super.key});
  @override
  Widget build(BuildContext context) {
    HomeMenuController c = Get.put(HomeMenuController());
    Widget body() {
      return Obx(() {
        switch (controller.page.value) {
          case 0:
            return const DashboardView();
          case 1:
            return const HistoryActivityView();

          default:
            return const SizedBox();
        }
      });
    }

    return Scaffold(
      backgroundColor: AppColor.white6,
      bottomNavigationBar: const BottomBar(),
      floatingActionButton: const CardButton(),
      resizeToAvoidBottomInset: false,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: body(),
    );
  }
}
