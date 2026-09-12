import 'package:flutter/material.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white5,
      appBar: AppBar(
        backgroundColor: AppColor.white5,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Profile',
          style: AppFont.interBlack1.copyWith(
            fontSize: 18.sp,
            fontWeight: AppFont.semiBold,
          ),
        ),
      ),
      body: Obx(
        () => RefreshIndicator(
          onRefresh: controller.loadProfile,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
            children: [
              _profileHeader(),
              28.0.height,
              if (controller.isLoading.value && controller.user.value == null)
                const Center(child: CircularProgressIndicator())
              else ...[
                _infoTile(
                  icon: Icons.person_outline,
                  label: 'Nama',
                  value: controller.user.value?.name ?? '-',
                ),
                12.0.height,
                _infoTile(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: controller.user.value?.email ?? '-',
                ),
                12.0.height,
                _infoTile(
                  icon: Icons.badge_outlined,
                  label: 'Role',
                  value: controller.displayRole,
                ),
                12.0.height,
                _infoTile(
                  icon: Icons.verified_user_outlined,
                  label: 'Status',
                  value: controller.user.value?.isActive == true
                      ? 'Aktif'
                      : 'Tidak aktif',
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileHeader() {
    final currentUser = controller.user.value;
    return Column(
      children: [
        ProfilePicture(
          name: currentUser?.name ?? 'Pengguna',
          radius: 52,
          fontsize: 38.sp,
          random: true,
        ),
        16.0.height,
        Text(
          currentUser?.name ?? 'Pengguna',
          textAlign: TextAlign.center,
          style: AppFont.interBlack1.copyWith(
            fontSize: 22.sp,
            fontWeight: AppFont.semiBold,
          ),
        ),
        4.0.height,
        Text(
          controller.displayRole,
          style: AppFont.interGrey1.copyWith(fontSize: 14.sp),
        ),
      ],
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.white1,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.grey2),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColor.mainColor, size: 24),
          14.0.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: AppFont.interGrey1.copyWith(fontSize: 12.sp)),
                4.0.height,
                Text(
                  value,
                  style: AppFont.interBlack1.copyWith(
                    fontSize: 15.sp,
                    fontWeight: AppFont.semiBold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
