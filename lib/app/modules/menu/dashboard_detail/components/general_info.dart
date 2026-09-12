import 'package:flutter/material.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/models/product_model.dart';

class GeneralInfo extends StatelessWidget {
  final ProductModel product;

  const GeneralInfo({super.key, required this.product});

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
          listTile(title: 'Name', value: product.name),
          13.0.height,
          listTile(title: 'Category', value: product.category),
          13.0.height,
          listTile(
              title: 'Stok', value: '${product.stockCurrent} ${product.unit}'),
          13.0.height,
          listTile(
            title: 'SKU',
            value: product.sku,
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
