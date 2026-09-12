import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/modules/menu/history_activity/components/card_activity.dart';

import '../controllers/history_activity_controller.dart';

class HistoryActivityView extends GetView<HistoryActivityController> {
  const HistoryActivityView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(HistoryActivityController());
    return Scaffold(
      backgroundColor: AppColor.white5,
      appBar: AppBar(
        backgroundColor: AppColor.white5,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'History Activity',
          style: AppFont.interBlack1
              .copyWith(fontSize: 18.sp, fontWeight: AppFont.semiBold),
        ),
      ),
      body: Obx(
        () => RefreshIndicator(
          onRefresh: () => controller.getActivities(),
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.pixels >=
                      notification.metrics.maxScrollExtent - 120 &&
                  controller.hasMorePages.value) {
                controller.getActivities(refresh: false);
              }
              return false;
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  24.0.height,
                  if (controller.isLoading.value)
                    const Padding(
                      padding: EdgeInsets.only(top: 48),
                      child: CircularProgressIndicator(),
                    )
                  else if (controller.activities.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 48),
                      child: Text(
                        'Belum ada aktivitas.',
                        style: AppFont.interGrey1,
                      ),
                    )
                  else
                    ...controller.activities
                        .map((activity) => CardActivity(activity: activity)),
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
      ),
    );
  }
}
