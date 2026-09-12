import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/models/product_model.dart';
import 'package:get_base_code_v2/app/widgets/custom_status_text.dart';

class CardDashboard extends StatelessWidget {
  final ProductModel product;

  const CardDashboard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // if (data.status == 'inactive') return;
        Get.toNamed('/dashboard-detail', arguments: product);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        margin: const EdgeInsets.only(bottom: 15, left: 24, right: 24),
        decoration: BoxDecoration(
          color: AppColor.white1,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 0,
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 220.w,
                  child: Text(
                    product.name,
                    style: AppFont.interBlack1.copyWith(
                      fontWeight: AppFont.bold,
                      fontSize: 15.sp,
                      wordSpacing: 2,
                    ),
                  ),
                ),
                12.0.height,
                listTile(title: 'Kategori', value: product.category),
                4.0.height,
                listTile(
                    title: 'Stok',
                    value: '${product.stockCurrent} ${product.unit}'),
                4.0.height,
                listTile(
                  title: 'Dibuat',
                  value: _formatDate(product.createdAt),
                ),
                4.0.height,
                listTile(
                  title: 'Diubah',
                  value: _formatDate(product.updatedAt),
                ),
              ],
            ),
            Align(
              alignment: Alignment.topRight,
              child: CustomStatusText(
                status: product.stockStatus,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget listTile({required String title, required String value}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            title,
            style: AppFont.poppinsGrey1,
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: AppFont.poppinsBlack1,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    final local = date.toLocal();
    final padMonth = local.month.toString().padLeft(2, '0');
    final padDay = local.day.toString().padLeft(2, '0');
    final padHour = local.hour.toString().padLeft(2, '0');
    final padMinute = local.minute.toString().padLeft(2, '0');
    return '$padDay/$padMonth/${local.year} $padHour:$padMinute';
  }
}
