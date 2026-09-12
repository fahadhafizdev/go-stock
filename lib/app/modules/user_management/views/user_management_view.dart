import 'package:flutter/material.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/models/user_model.dart';

import '../controllers/user_management_controller.dart';

class UserManagementView extends GetView<UserManagementController> {
  const UserManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white5,
      appBar: AppBar(
        backgroundColor: AppColor.white5,
        elevation: 0,
        title: Text(
          'Management User',
          style: AppFont.interBlack1.copyWith(
            fontSize: 18.sp,
            fontWeight: AppFont.semiBold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.openUserForm,
        backgroundColor: AppColor.mainColor,
        child: Icon(Icons.add, color: AppColor.white1),
      ),
      body: Obx(
        () => RefreshIndicator(
          onRefresh: controller.getUsers,
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.pixels >=
                      notification.metrics.maxScrollExtent - 120 &&
                  controller.hasMorePages.value) {
                controller.getUsers(refresh: false);
              }
              return false;
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 96),
              children: [
                if (controller.isLoading.value)
                  const Padding(
                    padding: EdgeInsets.only(top: 48),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (controller.users.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 48),
                    child: Center(
                        child:
                            Text('Belum ada user.', style: AppFont.interGrey1)),
                  )
                else
                  ...controller.users.map(_userCard),
                if (controller.isLoadingMore.value)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _userCard(UserModel user) {
    final role = controller.roleLabel(user.role);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.white1,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColor.grey2),
      ),
      child: Row(
        children: [
          ProfilePicture(
            name: user.name ?? 'User',
            radius: 24,
            fontsize: 18,
            random: true,
          ),
          12.0.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name ?? '-',
                  style: AppFont.interBlack1
                      .copyWith(fontWeight: AppFont.semiBold),
                ),
                3.0.height,
                Text(user.email ?? '-', style: AppFont.interGrey1),
                5.0.height,
                Text(
                  '$role • ${user.isActive == true ? 'Aktif' : 'Tidak aktif'}',
                  style: AppFont.interGrey1.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            color: AppColor.white1,
            onSelected: (value) {
              if (value == 'edit') controller.openUserForm(user);
              if (value == 'delete') controller.deleteUser(user);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'delete', child: Text('Nonaktifkan')),
            ],
          ),
        ],
      ),
    );
  }
}
