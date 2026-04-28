import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/features/search/controller/search_controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class SearchScreens extends StatelessWidget {
  const SearchScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ControllerSearch());
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding20),
          ),
          child: Icon(
            Icons.arrow_back_ios,
            size: getHeight(AppDimensions.icon20),
            color: AppColors.backgroundDark,
          ),
        ),
        title: CustomText(
          text: AppStrings.search.tr,
          fontWeight: FontWeight.w600,
          fontSize: getSp(AppDimensions.font20),
          color: AppColors.backgroundDark,
          fontFamily: AppFont.popinice,
        ),
      ),
      body: ListView.builder(
        itemCount: controller.searchItem.length,

        itemBuilder: (context, index) {
          final item = controller.searchItem[index];
          return Padding(
            padding: EdgeInsets.only(
              top: getHeight(AppDimensions.padding24),
              left: getWidth(AppDimensions.padding24),
              right: getWidth(AppDimensions.padding24),
            ),
            child: InkWell(
              onTap: () {
                if (index == 0) {
                  Get.toNamed(AppRoutes.searchForBranchScreens);
                }
                if (index == 1) {
                  Get.toNamed(AppRoutes.interestRateScreens);
                }
                if (index == 2) {
                  Get.toNamed(AppRoutes.exchangeAteScreens);
                }
                if (index == 3) {
                  Get.toNamed(AppRoutes.exchangeScreens);
                }
              },
              child: Container(
                width: getWidth(double.infinity),
                padding: EdgeInsetsGeometry.only(
                  top: getHeight(AppDimensions.padding16),
                  bottom: getHeight(AppDimensions.padding16),
                  left: getWidth(AppDimensions.padding16),
                  right: getWidth(AppDimensions.padding16),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    getRadius(AppDimensions.radius16),
                  ),
                  color: AppColors.elevatedSurfaceLight,
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: item['title'],
                          fontWeight: FontWeight.w600,
                          fontSize: AppDimensions.font16,
                          color: AppColors.backgroundDark,
                          fontFamily: AppFont.popinice,
                        ),
                        SizedBox(height: getHeight(AppDimensions.space8)),
                        CustomText(
                          text: item['subtitle'],
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.popinice,
                          fontSize: AppDimensions.font12,
                          color: AppColors.backgroundDark.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    SizedBox(
                      height: getHeight(AppDimensions.imageHeight80),
                      child: CustomSvgIcon(
                        assetName: item['imagePath'],
                        boxFit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
