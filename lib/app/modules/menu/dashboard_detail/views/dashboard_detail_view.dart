import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/extension/extension.dart';
import 'package:get_base_code_v2/app/config/theme/app_color.dart';
import 'package:get_base_code_v2/app/modules/menu/dashboard_detail/components/general_info.dart';
import 'package:get_base_code_v2/app/widgets/custom_appbar.dart';

import '../controllers/dashboard_detail_controller.dart';

class DashboardDetailView extends GetView<DashboardDetailController> {
  const DashboardDetailView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColor.white5,
        appBar: CustomAppbar(
          appBar: AppBar(),
          title: 'Detail Product',
        ),
        body: Column(
          children: [
            24.0.height,
            GeneralInfo(),
          ],
        ));
  }
}
