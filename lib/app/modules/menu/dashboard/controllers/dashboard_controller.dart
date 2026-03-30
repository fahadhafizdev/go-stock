import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  TextEditingController searchCtx = TextEditingController(text: '');
  RxBool refreshState = false.obs;
  void setState() {
    refreshState.value = true;
    refreshState.value = false;
  }
}
