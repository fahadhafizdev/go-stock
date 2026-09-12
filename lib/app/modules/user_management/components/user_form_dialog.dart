import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/models/user_model.dart';

import '../controllers/user_management_controller.dart';

class UserFormDialog extends StatefulWidget {
  final UserModel? user;

  const UserFormDialog({super.key, this.user});

  @override
  State<UserFormDialog> createState() => _UserFormDialogState();
}

class _UserFormDialogState extends State<UserFormDialog> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController nameCtx;
  late final TextEditingController emailCtx;
  late final TextEditingController passwordCtx;
  late String role;
  late bool isActive;

  bool get isEdit => widget.user != null;

  @override
  void initState() {
    super.initState();
    nameCtx = TextEditingController(text: widget.user?.name ?? '');
    emailCtx = TextEditingController(text: widget.user?.email ?? '');
    passwordCtx = TextEditingController();
    final existingRole = widget.user?.role;
    role = UserManagementController.roles.contains(existingRole)
        ? existingRole!
        : 'admin';
    isActive = widget.user?.isActive ?? true;
  }

  @override
  void dispose() {
    nameCtx.dispose();
    emailCtx.dispose();
    passwordCtx.dispose();
    super.dispose();
  }

  InputDecoration decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: AppColor.white1,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.grey2),
      ),
    );
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;
    final values = <String, dynamic>{
      'name': nameCtx.text.trim(),
      'email': emailCtx.text.trim(),
      'role': role,
      'is_active': isActive,
    };
    if (passwordCtx.text.trim().isNotEmpty) {
      values['password'] = passwordCtx.text.trim();
    }
    Get.back(result: values);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(isEdit ? 'Edit User' : 'Tambah User'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameCtx,
                  decoration: decoration('Nama', Icons.person_outline),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Nama wajib diisi'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: emailCtx,
                  keyboardType: TextInputType.emailAddress,
                  decoration: decoration('Email', Icons.email_outlined),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email wajib diisi';
                    }
                    if (!GetUtils.isEmail(value.trim())) {
                      return 'Format email tidak valid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: passwordCtx,
                  obscureText: true,
                  decoration: decoration(
                    isEdit ? 'Password baru (opsional)' : 'Password',
                    Icons.lock_outline,
                  ),
                  validator: (value) {
                    if (!isEdit && (value == null || value.isEmpty)) {
                      return 'Password wajib diisi';
                    }
                    if (value != null && value.isNotEmpty && value.length < 8) {
                      return 'Minimal 8 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: role,
                  dropdownColor: AppColor.white1,
                  isExpanded: true,
                  decoration: decoration('Role', Icons.badge_outlined),
                  items: UserManagementController.roles
                      .map(
                        (item) => DropdownMenuItem(
                          value: item,
                          child: Text(item == 'head_admin'
                              ? 'Head Admin'
                              : item.capitalizeFirst!),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => role = value ?? role),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Akun aktif'),
                  value: isActive,
                  onChanged: (value) => setState(() => isActive = value),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
        ElevatedButton(
          onPressed: submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.mainColor,
            foregroundColor: AppColor.white1,
          ),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
