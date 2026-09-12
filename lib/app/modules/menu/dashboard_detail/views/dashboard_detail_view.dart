import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/config/extension/extension.dart';
import 'package:get_base_code_v2/app/config/theme/app_color.dart';
import 'package:get_base_code_v2/app/modules/menu/dashboard_detail/components/general_info.dart';
import 'package:get_base_code_v2/app/widgets/custom_appbar.dart';
import 'package:get_base_code_v2/app/widgets/custom_button.dart';
import 'package:get_base_code_v2/app/widgets/custom_text_field.dart';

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
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  24.0.height,
                  Obx(() {
                    final product = controller.product.value;
                    return product == null
                        ? const SizedBox.shrink()
                        : GeneralInfo(product: product);
                  }),
                  18.0.height,
                  inputQty(),
                  18.0.height,
                  buttonAddQty(),
                ],
              ),
            ),
            btnUpdateStock(),
          ],
        ));
  }

  Widget inputQty() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Stock Target',
              style: AppFont.interBlack1,
            ),
          ),
          12.0.height,
          CustomTextField(
            controller: controller.stockCtx,
            hint: 'Masukkan stok akhir',
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            textInputType: TextInputType.number,
          ),
        ],
      ),
    );
  }

  Widget buttonAddQty() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          CustomButton(
            isLoading: false,
            func: () => controller.adjustStock(1),
            text: '+',
            fontSize: 30.sp,
            btnStyle: AppButtonStyle.btnDefault,
          ),
          12.0.height,
          CustomButton(
            isLoading: false,
            func: () => controller.adjustStock(-1),
            text: '-',
            fontSize: 30.sp,
            btnStyle: AppButtonStyle.btnNegative,
          ),
        ],
      ),
    );
  }

  Widget btnUpdateStock() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: AppDimen.wInfinit,
        padding: const EdgeInsets.all(24),
        color: AppColor.white1,
        child: Obx(() => CustomButton(
              isLoading: controller.isLoading.value,
              func: controller.updateStock,
              text: 'Update Stock',
              fontSize: 18.sp,
              btnStyle: AppButtonStyle.btnDefault,
            )),
      ),
    );
  }
}
