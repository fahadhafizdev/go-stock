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
    Get.put(DashboardController());
    return Obx(
      () => RefreshIndicator(
        onRefresh: () => controller.getProducts(),
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.pixels >=
                    notification.metrics.maxScrollExtent - 120 &&
                controller.hasMorePages.value) {
              controller.getProducts(refresh: false);
            }
            return false;
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                profileView(),
                18.0.height,
                const DashboardSearch(),
                18.0.height,
                if (controller.isLoading.value)
                  const Padding(
                    padding: EdgeInsets.only(top: 48),
                    child: CircularProgressIndicator(),
                  )
                else if (controller.products.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 48),
                    child: Text(
                      'Belum ada produk.',
                      style: AppFont.interGrey1,
                    ),
                  )
                else
                  ...controller.products
                      .map((product) => CardDashboard(product: product)),
                if (controller.isLoadingMore.value)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  ),
                100.0.height,
              ],
            ),
          ),
        ),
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
            'Halo,\n${controller.currentUser.value?.name ?? 'Pengguna'}',
            style: AppFont.poppinsWhite1.copyWith(
              fontWeight: AppFont.semiBold,
              fontSize: 20.sp,
            ),
          ),
          IconButton(
            onPressed: () => Get.toNamed('/profile'),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 60, height: 60),
            icon: ProfilePicture(
              name: controller.currentUser.value?.name ?? 'Pengguna',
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
