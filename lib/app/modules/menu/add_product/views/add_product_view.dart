import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/widgets/custom_appbar.dart';
import 'package:get_base_code_v2/app/widgets/custom_button.dart';
import 'package:get_base_code_v2/app/widgets/custom_text_field.dart';

import '../components/success_page.dart';
import '../controllers/add_product_controller.dart';

class AddProductView extends GetView<AddProductController> {
  const AddProductView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white5,
      appBar: CustomAppbar(
        appBar: AppBar(),
        title: 'Add Product',
      ),
      body: Stack(
        children: [
          Column(
            children: [
              24.0.height,
              inputName(),
              12.0.height,
              inputCategory(),
              12.0.height,
              inputStock(),
            ],
          ),
          btnConfirm(),
        ],
      ),
    );
  }

  Widget btnConfirm() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: CustomButton(
        margin: const EdgeInsets.all(24),
        isLoading: false,
        func: () {
          Get.to(() => const SuccessPage());
        },
        text: 'Confirm',
        fontSize: 18.sp,
        btnStyle: AppButtonStyle.btnDefault,
      ),
    );
  }

  Widget inputStock() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Stock',
              style: AppFont.interBlack1.copyWith(
                fontSize: 12.sp,
                fontWeight: AppFont.semiBold,
              ),
            ),
          ),
          12.0.height,
          CustomTextField(
            controller: controller.stockCtx,
            hint: 'Input Stock',
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            textInputType: TextInputType.number,
          ),
        ],
      ),
    );
  }

  Widget inputName() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Name',
              style: AppFont.interBlack1.copyWith(
                fontSize: 12.sp,
                fontWeight: AppFont.semiBold,
              ),
            ),
          ),
          12.0.height,
          CustomTextField(
            controller: controller.nameCtx,
            hint: 'Input Name',
          ),
        ],
      ),
    );
  }

  Widget inputCategory() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Category',
              style: AppFont.interBlack1.copyWith(
                fontSize: 12.sp,
                fontWeight: AppFont.semiBold,
              ),
            ),
          ),
          12.0.height,
          CustomTextField(
            controller: controller.categoryCtx,
            hint: 'Choose Category',
            suffixIcons: Icon(
              Icons.keyboard_arrow_down,
              color: AppColor.grey1,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}
