import 'package:flutter/material.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/utils/util_currency_format.dart';

class GeneralInfo extends StatelessWidget {
  const GeneralInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          SizedBox(
            width: 220.w,
            child: Text(
              'General Info',
              style: AppFont.interBlack1.copyWith(
                fontWeight: AppFont.bold,
                fontSize: 16.sp,
                wordSpacing: 2,
              ),
            ),
          ),
          12.0.height,
          listTile(title: 'Name', value: 'Teh Botol Sosro'),
          13.0.height,
          listTile(title: 'Category', value: 'Minuman'),
          13.0.height,
          listTile(title: 'Stok', value: '100'),
          13.0.height,
          listTile(
            title: 'Price',
            value: UtilCurrencyFormat().currency1(10000),
          ),
          4.0.height,
        ],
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
