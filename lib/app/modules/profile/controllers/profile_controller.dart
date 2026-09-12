import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_base_code_v2/app/data/endpoint/inventory_endpoint.dart';
import 'package:get_base_code_v2/app/data/models/user_model.dart';
import 'package:get_base_code_v2/app/data/services/custom_service.dart';
import 'package:get_base_code_v2/app/data/services/share_prefference_service.dart';
import 'package:get_base_code_v2/app/utils/util_snackbar.dart';

class ProfileController extends GetxController {
  final user = Rxn<UserModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  String get displayRole {
    switch (user.value?.role) {
      case 'head_admin':
        return 'Head Admin';
      case 'admin':
        return 'Admin';
      case 'user':
        return 'User';
      default:
        return '-';
    }
  }

  bool get isHeadAdmin => user.value?.role == 'head_admin';

  Future<void> loadProfile() async {
    final storedUser = await SharedPrefferenceService().getUserModel();
    if (storedUser != null) {
      try {
        user.value = UserModel.fromJson(
          Map<String, dynamic>.from(jsonDecode(storedUser) as Map),
        );
      } on FormatException {
        // The API request below will replace an invalid cached profile.
      }
    }

    isLoading.value = true;
    try {
      final response = await CustomService().request(
        url: InventoryEndpoint.me,
        method: Method.get,
      );
      final freshUser = UserModel.fromJson(
        Map<String, dynamic>.from(response['data'] as Map),
      );
      user.value = freshUser;
      await SharedPrefferenceService().saveUserModel(freshUser);
    } on ApiException catch (error) {
      if (user.value == null) {
        UtilSnackBar().show(title: 'Profil', message: error.message);
      }
    } finally {
      isLoading.value = false;
    }
  }
}
