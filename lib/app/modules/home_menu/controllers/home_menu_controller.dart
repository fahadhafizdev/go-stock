import 'package:get/get.dart';

class HomeMenuController extends GetxController {
  //TODO: Implement HomeMenuController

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

  RxInt page = 0.obs;
  void change(int value) => page.value = value;
}
