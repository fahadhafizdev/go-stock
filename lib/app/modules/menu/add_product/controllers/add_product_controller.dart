import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/data/endpoint/inventory_endpoint.dart';
import 'package:get_base_code_v2/app/data/models/product_model.dart';
import 'package:get_base_code_v2/app/data/services/custom_service.dart';
import 'package:get_base_code_v2/app/modules/menu/dashboard/controllers/dashboard_controller.dart';
import 'package:get_base_code_v2/app/utils/util_snackbar.dart';

import '../components/success_page.dart';

class AddProductController extends GetxController {
  static const categories = <String>[
    'Minuman',
    'Snack',
    'Makanan',
    'Bahan Baku',
    'Perlengkapan',
    'Lainnya',
  ];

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
    stockCtx.dispose();
    nameCtx.dispose();
    categoryCtx.dispose();
    super.onClose();
  }

  TextEditingController stockCtx = TextEditingController();
  TextEditingController nameCtx = TextEditingController();
  TextEditingController categoryCtx = TextEditingController();
  RxnString selectedCategory = RxnString();
  RxBool isLoading = false.obs;

  void selectCategory(String? category) {
    if (category == null) return;
    selectedCategory.value = category;
    categoryCtx.text = category;
  }

  Future<void> createProduct() async {
    final name = nameCtx.text.trim();
    final category = categoryCtx.text.trim();
    final stock = int.tryParse(stockCtx.text.trim());
    if (name.isEmpty || category.isEmpty || stock == null) {
      UtilSnackBar().show(
        title: 'Produk',
        message: 'Nama, kategori, dan stok wajib diisi dengan benar.',
      );
      return;
    }
    if (isLoading.value) return;

    isLoading.value = true;
    try {
      final response = await CustomService().request(
        url: InventoryEndpoint.products,
        method: Method.post,
        params: {
          'sku': 'SKU-${DateTime.now().millisecondsSinceEpoch}',
          'name': name,
          'category': category,
          'unit': 'pcs',
          'stock_initial': stock,
          'minimum_stock': 5,
        },
      );
      final product = ProductModel.fromJson(
        Map<String, dynamic>.from(response['data'] as Map),
      );
      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().addProduct(product);
      }
      Get.to(() => const SuccessPage());
    } on ApiException catch (error) {
      UtilSnackBar().show(title: 'Produk gagal dibuat', message: error.message);
    } finally {
      isLoading.value = false;
    }
  }
}
