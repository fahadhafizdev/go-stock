import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/data/endpoint/inventory_endpoint.dart';
import 'package:get_base_code_v2/app/data/models/product_model.dart';
import 'package:get_base_code_v2/app/data/services/custom_service.dart';
import 'package:get_base_code_v2/app/modules/menu/dashboard/controllers/dashboard_controller.dart';
import 'package:get_base_code_v2/app/utils/util_snackbar.dart';

import '../components/success_page.dart';

class DashboardDetailController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    final argument = Get.arguments;
    if (argument is ProductModel) {
      product.value = argument;
      _syncStockInput(argument, force: true);
      getProduct();
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    stockCtx.dispose();
    super.onClose();
  }

  TextEditingController stockCtx = TextEditingController();
  Rxn<ProductModel> product = Rxn<ProductModel>();
  RxBool isLoading = false.obs;

  void _syncStockInput(
    ProductModel value, {
    int? previousStock,
    bool force = false,
  }) {
    final displayedStock = int.tryParse(stockCtx.text.trim());
    final canUpdate = force ||
        stockCtx.text.trim().isEmpty ||
        (previousStock != null && displayedStock == previousStock);
    if (canUpdate) {
      stockCtx.text = value.stockCurrent.toString();
      stockCtx.selection =
          TextSelection.collapsed(offset: stockCtx.text.length);
    }
  }

  void adjustStock(int delta) {
    final current =
        int.tryParse(stockCtx.text.trim()) ?? product.value?.stockCurrent ?? 0;
    final next = current + delta;
    stockCtx.text = (next < 0 ? 0 : next).toString();
    stockCtx.selection = TextSelection.collapsed(offset: stockCtx.text.length);
  }

  Future<void> getProduct() async {
    final currentProduct = product.value;
    if (currentProduct == null) return;
    try {
      final response = await CustomService().request(
        url: InventoryEndpoint.product(currentProduct.id),
        method: Method.get,
      );
      final previousStock = currentProduct.stockCurrent;
      final updatedProduct = ProductModel.fromJson(
        Map<String, dynamic>.from(response['data'] as Map),
      );
      product.value = updatedProduct;
      _syncStockInput(updatedProduct, previousStock: previousStock);
    } on ApiException catch (error) {
      UtilSnackBar().show(title: 'Produk', message: error.message);
    }
  }

  Future<void> updateStock() async {
    final currentProduct = product.value;
    final targetStock = int.tryParse(stockCtx.text.trim());
    if (currentProduct == null || targetStock == null || targetStock < 0) {
      UtilSnackBar().show(
        title: 'Stok',
        message: 'Masukkan jumlah stok yang valid (minimal 0).',
      );
      return;
    }
    if (isLoading.value) return;

    isLoading.value = true;
    try {
      final response = await CustomService().request(
        url: InventoryEndpoint.stockMovements(currentProduct.id),
        method: Method.post,
        params: {
          'type': 'correction',
          'stock_after': targetStock,
          'reason': 'Penyesuaian stok dari aplikasi mobile',
          'version': currentProduct.version,
        },
      );
      final data = Map<String, dynamic>.from(response['data'] as Map);
      final updatedProduct = ProductModel.fromJson(
        Map<String, dynamic>.from(data['product'] as Map),
      );
      product.value = updatedProduct;
      _syncStockInput(updatedProduct, force: true);
      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().updateProduct(updatedProduct);
      }
      Get.to(() => const SuccessPage());
    } on ApiException catch (error) {
      if (error.statusCode == 409) await getProduct();
      UtilSnackBar()
          .show(title: 'Stok gagal diperbarui', message: error.message);
    } finally {
      isLoading.value = false;
    }
  }
}
