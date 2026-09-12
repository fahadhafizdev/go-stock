import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_base_code_v2/app/config/config.dart';
import 'package:get_base_code_v2/app/data/src/image_string.dart';
import 'package:get_base_code_v2/app/widgets/custom_text_field.dart';

import '../../controllers/dashboard_controller.dart';

class DashboardSearch extends StatelessWidget {
  const DashboardSearch({super.key});

  @override
  Widget build(BuildContext context) {
    DashboardController c = Get.find();
    Timer? debounce;
    Widget search() {
      return Obx(() => Expanded(
            child: CustomTextField(
              controller: c.searchCtx,
              hint: 'Cari Barang',
              suffixIcons: c.refreshState.value
                  ? null
                  : c.searchCtx.text.isEmpty
                      ? Icon(
                          Icons.search_outlined,
                          color: AppColor.grey3,
                        )
                      : GestureDetector(
                          onTap: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            c.clearSearch();
                          },
                          child: Icon(
                            Icons.close,
                            color: AppColor.grey3,
                          ),
                        ),
              onChanged: (value) {
                c.setState();

                if (debounce?.isActive ?? false) debounce!.cancel();
                debounce = Timer(const Duration(milliseconds: 1000), () {
                  c.searchProducts();
                });
              },
            ),
          ));
    }

    Widget filter() {
      return Obx(
        () => GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
            c.showFilterDialog();
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: AppColor.white1,
                  border: Border.all(color: AppColor.grey2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    ImageString.iconFilter,
                    height: 16,
                    width: 16,
                  ),
                ),
              ),
              if (c.hasActiveFilters)
                Positioned(
                  top: -3,
                  right: -3,
                  child: Container(
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                      color: AppColor.red2,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColor.white1, width: 1.5),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          search(),
          8.0.width,
          filter(),
        ],
      ),
    );
  }
}
