import 'package:flutter/material.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/models/audit_log_model.dart';
import 'package:get_base_code_v2/app/utils/util_date_format.dart';

class CardActivity extends StatelessWidget {
  final AuditLogModel activity;

  const CardActivity({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Container(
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
            activity.action.replaceAll('.', ' ').toUpperCase(),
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
                  '${activity.actorName ?? 'Sistem'} • ${activity.createdAt == null ? '-' : UtilDateFormat().formatDate2(activity.createdAt!)}',
                  style: AppFont.interGrey1.copyWith(fontSize: 10.sp),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
