import 'package:get/get.dart';
import 'package:get_base_code_v2/app/data/services/share_prefference_service.dart';

class SplashController extends GetxController {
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

  Future<void> initSplash() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    final token = await SharedPrefferenceService().getToken();
    Get.offAllNamed(token == null ? '/login' : '/home-menu');
  }
}
