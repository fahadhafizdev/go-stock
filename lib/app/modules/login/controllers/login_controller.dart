import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/data/endpoint/inventory_endpoint.dart';
import 'package:get_base_code_v2/app/data/models/user_model.dart';
import 'package:get_base_code_v2/app/data/services/custom_service.dart';
import 'package:get_base_code_v2/app/data/services/share_prefference_service.dart';
import 'package:get_base_code_v2/app/utils/util_snackbar.dart';

class LoginController extends GetxController {
  @override
  void onClose() {
    emailCtx.dispose();
    passwordCtx.dispose();
    super.onClose();
  }

  TextEditingController emailCtx = TextEditingController();
  TextEditingController passwordCtx = TextEditingController();

  RxBool isLoading = false.obs;

  Future<void> login() async {
    final email = emailCtx.text.trim();
    final password = passwordCtx.text;
    if (email.isEmpty || password.isEmpty) {
      UtilSnackBar().show(
        title: 'Login',
        message: 'Email dan kata sandi wajib diisi.',
      );
      return;
    }

    if (isLoading.value) return;
    isLoading.value = true;
    try {
      final response = await CustomService().request(
        url: InventoryEndpoint.login,
        method: Method.post,
        withToken: false,
        params: {
          'email': email,
          'password': password,
          'device_name': 'go-stock-mobile',
        },
      );
      final data = Map<String, dynamic>.from(response['data'] as Map);
      await SharedPrefferenceService()
          .saveToken(data['access_token'] as String);
      await SharedPrefferenceService().saveUserModel(
        UserModel.fromJson(Map<String, dynamic>.from(data['user'] as Map)),
      );
      Get.offAllNamed('/home-menu');
    } on ApiException catch (error) {
      UtilSnackBar().show(title: 'Login gagal', message: error.message);
    } finally {
      isLoading.value = false;
    }
  }
}
