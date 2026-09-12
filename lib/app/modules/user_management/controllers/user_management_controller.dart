import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/endpoint/inventory_endpoint.dart';
import 'package:get_base_code_v2/app/data/models/user_model.dart';
import 'package:get_base_code_v2/app/data/services/custom_service.dart';
import 'package:get_base_code_v2/app/data/services/share_prefference_service.dart';
import 'package:get_base_code_v2/app/utils/util_snackbar.dart';

import '../components/user_form_dialog.dart';

class UserManagementController extends GetxController {
  static const roles = <String>['user', 'admin', 'head_admin'];

  final users = <UserModel>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final hasMorePages = true.obs;
  final searchCtx = TextEditingController();
  int _page = 1;

  @override
  void onInit() {
    super.onInit();
    getUsers();
  }

  @override
  void onClose() {
    searchCtx.dispose();
    super.onClose();
  }

  Future<void> getUsers({bool refresh = true}) async {
    if (refresh) {
      _page = 1;
      hasMorePages.value = true;
      isLoading.value = true;
    } else if (isLoadingMore.value || !hasMorePages.value) {
      return;
    } else {
      isLoadingMore.value = true;
    }

    try {
      final response = await CustomService().request(
        url: InventoryEndpoint.users,
        method: Method.get,
        queryParameters: {
          'page': _page,
          'per_page': 15,
          if (searchCtx.text.trim().isNotEmpty) 'search': searchCtx.text.trim(),
        },
      );
      final data = Map<String, dynamic>.from(response['data'] as Map);
      final items = (data['items'] as List<dynamic>)
          .map((item) =>
              UserModel.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList();
      final pagination = Map<String, dynamic>.from(data['pagination'] as Map);
      if (refresh) {
        users.assignAll(items);
      } else {
        users.addAll(items);
      }
      hasMorePages.value = pagination['has_more_pages'] as bool? ?? false;
      if (hasMorePages.value) _page++;
    } on ApiException catch (error) {
      if (error.statusCode == 401) {
        await SharedPrefferenceService().clear();
        Get.offAllNamed('/login');
      } else {
        UtilSnackBar().show(title: 'Manajemen User', message: error.message);
      }
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  Future<void> openUserForm([UserModel? user]) async {
    final values = await Get.dialog<Map<String, dynamic>>(
      UserFormDialog(user: user),
    );
    if (values == null) return;

    if (user == null) {
      await createUser(values);
    } else {
      await updateUser(user, values);
    }
  }

  Future<void> createUser(Map<String, dynamic> values) async {
    try {
      final response = await CustomService().request(
        url: InventoryEndpoint.users,
        method: Method.post,
        params: values,
      );
      final created = UserModel.fromJson(
        Map<String, dynamic>.from(response['data'] as Map),
      );
      users.insert(0, created);
      UtilSnackBar().show(
          title: 'Manajemen User',
          message: 'Akun berhasil dibuat.',
          color: AppColor.green2);
    } on ApiException catch (error) {
      UtilSnackBar().show(title: 'Gagal membuat akun', message: error.message);
    }
  }

  Future<void> updateUser(UserModel user, Map<String, dynamic> values) async {
    if (user.id == null) return;
    try {
      final response = await CustomService().request(
        url: InventoryEndpoint.user(user.id!),
        method: Method.patch,
        params: values,
      );
      final updated = UserModel.fromJson(
        Map<String, dynamic>.from(response['data'] as Map),
      );
      final index = users.indexWhere((item) => item.id == updated.id);
      if (index >= 0) users[index] = updated;
      UtilSnackBar().show(
          title: 'Manajemen User',
          message: 'Akun berhasil diperbarui.',
          color: AppColor.green2);
    } on ApiException catch (error) {
      UtilSnackBar()
          .show(title: 'Gagal memperbarui akun', message: error.message);
    }
  }

  Future<void> deleteUser(UserModel user) async {
    if (user.id == null) return;
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Nonaktifkan akun?'),
        content: Text('Akses akun ${user.name ?? ''} akan dinonaktifkan.'),
        actions: [
          TextButton(
              onPressed: () => Get.back(result: false),
              child: const Text('Batal')),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColor.red2),
            child: const Text('Nonaktifkan',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await CustomService().request(
        url: InventoryEndpoint.user(user.id!),
        method: Method.delete,
      );
      users.removeWhere((item) => item.id == user.id);
      UtilSnackBar().show(
          title: 'Manajemen User',
          message: 'Akun berhasil dihapus.',
          color: AppColor.green2);
    } on ApiException catch (error) {
      UtilSnackBar()
          .show(title: 'Gagal menghapus akun', message: error.message);
    }
  }

  String roleLabel(String? role) {
    switch (role) {
      case 'head_admin':
        return 'Head Admin';
      case 'admin':
        return 'Admin';
      default:
        return 'User';
    }
  }
}
