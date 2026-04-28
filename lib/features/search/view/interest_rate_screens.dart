import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/features/search/controller/search_controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class InterestRateScreens extends StatelessWidget {
  const InterestRateScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ControllerSearch());
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(AppDimensions.padding20)),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Icon(
              Icons.arrow_back_ios,
              size: getHeight(AppDimensions.icon24),
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.interestRate.tr,
          fontSize: getSp(AppDimensions.font20),
          fontWeight: FontWeight.w600,
          color: AppColors.backgroundDark,
          fontFamily: AppFont.popinice,
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(getRadius(AppDimensions.padding26)),
        child: Column(
          children: [
            Row(
              children: [
                CustomText(
                  text: AppStrings.interestKind.tr,
                  fontSize: AppDimensions.font16,
                  color: AppColors.backgroundDark.withValues(alpha: 0.3),
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.popinice,
                ),
                Spacer(),
                CustomText(
                  text: AppStrings.deposit.tr,
                  fontSize: AppDimensions.font16,
                  color: AppColors.backgroundDark.withValues(alpha: 0.3),
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.popinice,
                ),
                SizedBox(width: getWidth(AppDimensions.space24)),
                CustomText(
                  text: AppStrings.rate.tr,
                  fontSize: AppDimensions.font16,
                  color: AppColors.backgroundDark.withValues(alpha: 0.3),
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.popinice,
                ),
              ],
            ),
            SizedBox(height: AppDimensions.space32),
            Expanded(
              child: ListView.builder(
                itemCount: controller.interestRateList.length,
                itemBuilder: (context, index) {
                  final item = controller.interestRateList[index];
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.languageScreens),
                        child: Row(
                          children: [
                            CustomText(
                              text: item['title'],
                              fontSize: getSp(AppDimensions.font16),
                              fontWeight: FontWeight.w400,
                              color: AppColors.backgroundDark,
                            ),
                            Spacer(),
                            CustomText(
                              text: item['min'],
                              fontSize: getSp(AppDimensions.font16),
                              fontWeight: FontWeight.w400,
                              color: AppColors.backgroundDark,
                            ),
                            SizedBox(width: getWidth(AppDimensions.space35)),
                            CustomText(
                              text: item['action'],
                              fontSize: getSp(AppDimensions.font16),
                              fontWeight: FontWeight.w400,
                              color: AppColors.primaryLight,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space10)),
                      Divider(),
                      SizedBox(height: getHeight(AppDimensions.space16)),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
