import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/utils/util_currency_format.dart';
import 'package:get_base_code_v2/app/widgets/custom_status_text.dart';

class CardActivity extends StatelessWidget {
  const CardActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // if (data.status == 'inactive') return;
        // Get.toNamed('/dashboard-detail', arguments: {'id': null});
      },
      child: Container(
        width: AppDimen.wInfinit,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Teh Botol Sosro',
              style: AppFont.interBlack1.copyWith(
                fontWeight: AppFont.bold,
                fontSize: 13.sp,
                wordSpacing: 2,
              ),
            ),
            5.0.height,
            Row(
              children: [
                Icon(Icons.access_time, size: 15, color: AppColor.grey1),
                5.0.width,
                Expanded(
                  child: Text(
                    '8-07-2024, 19:00',
                    style: AppFont.interGrey1.copyWith(fontSize: 10.sp),
                  ),
                ),
              ],
            )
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
}
