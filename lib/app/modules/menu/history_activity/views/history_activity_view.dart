import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/modules/menu/history_activity/components/card_activity.dart';

import '../controllers/history_activity_controller.dart';

class HistoryActivityView extends GetView<HistoryActivityController> {
  const HistoryActivityView({super.key});
  @override
  Widget build(BuildContext context) {
    HistoryActivityController c = Get.put(HistoryActivityController());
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            24.0.height,
            CardActivity(),
            CardActivity(),
            CardActivity(),
            CardActivity(),
          ],
        ),
      ),
    );
  }
}
