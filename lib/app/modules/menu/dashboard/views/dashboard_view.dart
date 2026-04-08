import 'package:flutter/material.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/modules/menu/dashboard/components/card_dashboard.dart';
import 'package:get_base_code_v2/app/modules/menu/dashboard/components/search/dashboard_search.dart';

import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    DashboardController c = Get.put(DashboardController());
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          profileView(),
          18.0.height,
          DashboardSearch(),
          18.0.height,
          CardDashboard(),
          CardDashboard(),
          CardDashboard(),
          CardDashboard(),
          100.0.height,
        ],
      ),
    );
  }

  Widget profileView() {
    return Container(
      height: 170,
      padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
      decoration: BoxDecoration(
        color: AppColor.mainColor,
        borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Hallo,\nDaffa',
            style: AppFont.poppinsWhite1.copyWith(
              fontWeight: AppFont.semiBold,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(
            height: 60,
            width: 60,
            child: ProfilePicture(
              name: 'Daffa',
              radius: 30,
              fontsize: 24.sp,
              random: true,
            ),
          ),
        ],
      ),
    );
  }
}
