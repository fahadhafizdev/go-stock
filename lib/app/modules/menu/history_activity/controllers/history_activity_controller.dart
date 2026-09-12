import 'package:get/get.dart';
import 'package:get_base_code_v2/app/data/endpoint/inventory_endpoint.dart';
import 'package:get_base_code_v2/app/data/models/audit_log_model.dart';
import 'package:get_base_code_v2/app/data/models/product_model.dart';
import 'package:get_base_code_v2/app/data/services/custom_service.dart';
import 'package:get_base_code_v2/app/utils/util_snackbar.dart';

class HistoryActivityController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getActivities();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  RxList<AuditLogModel> activities = <AuditLogModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  RxBool hasMorePages = true.obs;
  int _page = 1;

  Future<void> getActivities({bool refresh = true}) async {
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
        url: InventoryEndpoint.auditLogs,
        method: Method.get,
        queryParameters: {'page': _page, 'per_page': 15},
      );
      final data = Map<String, dynamic>.from(response['data'] as Map);
      final items = (data['items'] as List<dynamic>)
          .map((item) => AuditLogModel.fromJson(
                Map<String, dynamic>.from(item as Map),
              ))
          .toList();
      final pagination = PaginationModel.fromJson(
        Map<String, dynamic>.from(data['pagination'] as Map),
      );
      if (refresh) {
        activities.assignAll(items);
      } else {
        activities.addAll(items);
      }
      hasMorePages.value = pagination.hasMorePages;
      if (pagination.hasMorePages) _page++;
    } on ApiException catch (error) {
      UtilSnackBar().show(title: 'Riwayat aktivitas', message: error.message);
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }
}
