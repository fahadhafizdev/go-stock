import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/endpoint/inventory_endpoint.dart';
import 'package:get_base_code_v2/app/data/models/product_model.dart';
import 'package:get_base_code_v2/app/data/models/user_model.dart';
import 'package:get_base_code_v2/app/data/services/custom_service.dart';
import 'package:get_base_code_v2/app/data/services/share_prefference_service.dart';
import 'package:get_base_code_v2/app/utils/util_snackbar.dart';

class DashboardController extends GetxController {
  static const List<String> categoryOptions = [
    'Minuman',
    'Snack',
    'Makanan',
    'Bahan Baku',
    'Perlengkapan',
    'Lainnya',
  ];

  static const Map<String, String> stockStatusOptions = {
    'available': 'Available',
    'low_stock': 'Low Stock',
    'out_of_stock': 'Out of Stock',
  };

  @override
  void onInit() {
    super.onInit();
    getProducts();
    getCurrentUser();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    searchCtx.dispose();
    super.onClose();
  }

  TextEditingController searchCtx = TextEditingController(text: '');
  RxBool refreshState = false.obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  RxBool hasMorePages = true.obs;
  RxList<ProductModel> products = <ProductModel>[].obs;
  Rxn<UserModel> currentUser = Rxn<UserModel>();
  RxnString selectedCategory = RxnString();
  RxnString selectedStockStatus = RxnString();
  int _page = 1;

  bool get hasActiveFilters =>
      selectedCategory.value != null || selectedStockStatus.value != null;

  Future<void> getCurrentUser() async {
    final rawUser = await SharedPrefferenceService().getUserModel();
    if (rawUser != null) {
      currentUser.value = UserModel.fromJson(
        Map<String, dynamic>.from(
          jsonDecode(rawUser) as Map,
        ),
      );
    }
  }

  Future<void> getProducts({bool refresh = true}) async {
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
        url: InventoryEndpoint.products,
        method: Method.get,
        queryParameters: {
          'page': _page,
          'per_page': 15,
          if (searchCtx.text.trim().isNotEmpty) 'search': searchCtx.text.trim(),
          if (selectedCategory.value != null)
            'category': selectedCategory.value,
          if (selectedStockStatus.value != null)
            'stock_status': selectedStockStatus.value,
        },
      );
      final data = Map<String, dynamic>.from(response['data'] as Map);
      final items = (data['items'] as List<dynamic>)
          .map((item) =>
              ProductModel.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList();
      final pagination = PaginationModel.fromJson(
        Map<String, dynamic>.from(data['pagination'] as Map),
      );
      if (refresh) {
        products.assignAll(items);
      } else {
        products.addAll(items);
      }
      hasMorePages.value = pagination.hasMorePages;
      if (pagination.hasMorePages) _page++;
    } on ApiException catch (error) {
      if (error.statusCode == 401) {
        await SharedPrefferenceService().clear();
        Get.offAllNamed('/login');
      } else {
        UtilSnackBar().show(title: 'Produk', message: error.message);
      }
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  void searchProducts() => getProducts();

  Future<void> showFilterDialog() async {
    String? category = selectedCategory.value;
    String? stockStatus = selectedStockStatus.value;

    final result = await Get.dialog<Map<String, dynamic>>(
      AlertDialog(
        title: Text(
          'Filter Produk\n',
          style: AppFont.interBlack1.copyWith(
            fontWeight: AppFont.semiBold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColor.white1,
        content: StatefulBuilder(
          builder: (context, setDialogState) => _FilterDialogContent(
            category: category,
            stockStatus: stockStatus,
            onCategoryChanged: (value) {
              setDialogState(() => category = value);
            },
            onStatusChanged: (value) {
              setDialogState(() => stockStatus = value);
            },
            onSubmit: () => Get.back(result: {
              'category': category,
              'stock_status': stockStatus,
            }),
            onReset: () => Get.back(result: {'reset': true}),
          ),
        ),
        actions: const [],
        contentPadding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
      ),
      barrierDismissible: true,
    );

    if (result == null) return;
    if (result['reset'] == true) {
      selectedCategory.value = null;
      selectedStockStatus.value = null;
    } else {
      selectedCategory.value = result['category'] as String?;
      selectedStockStatus.value = result['stock_status'] as String?;
    }
    await getProducts();
  }

  void clearSearch() {
    searchCtx.clear();
    setState();
    getProducts();
  }

  void updateProduct(ProductModel product) {
    final index = products.indexWhere((item) => item.id == product.id);
    if (index >= 0) products[index] = product;
  }

  void addProduct(ProductModel product) => products.insert(0, product);
  void setState() {
    refreshState.value = true;
    refreshState.value = false;
  }
}

class _FilterDialogContent extends StatelessWidget {
  final String? category;
  final String? stockStatus;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onStatusChanged;
  final VoidCallback onSubmit;
  final VoidCallback onReset;

  const _FilterDialogContent({
    required this.category,
    required this.stockStatus,
    required this.onCategoryChanged,
    required this.onStatusChanged,
    required this.onSubmit,
    required this.onReset,
  });

  InputDecoration decoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppColor.white1,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.grey2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.mainColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            value: category,
            dropdownColor: AppColor.white1,
            isExpanded: true,
            decoration: decoration('Kategori'),
            hint: const Text('Semua kategori'),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text('Semua kategori'),
              ),
              ...DashboardController.categoryOptions.map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                ),
              ),
            ],
            onChanged: onCategoryChanged,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: stockStatus,
            dropdownColor: AppColor.white1,
            isExpanded: true,
            decoration: decoration('Status stok'),
            hint: const Text('Semua status'),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text('Semua status'),
              ),
              ...DashboardController.stockStatusOptions.entries.map(
                (item) => DropdownMenuItem<String>(
                  value: item.key,
                  child: Text(item.value),
                ),
              ),
            ],
            onChanged: onStatusChanged,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onReset,
                  child: const Text('Reset'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.mainColor,
                    foregroundColor: AppColor.white1,
                  ),
                  child: const Text('Terapkan'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
