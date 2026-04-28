import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/core/theme/app_colors.dart';
import 'package:i_bank/core/theme/app_dimensions.dart';
import 'package:i_bank/core/utils/app_size_class.dart';
import 'package:i_bank/core/utils/app_strings.dart';
import 'package:i_bank/core/widgets/custom_text.dart';
import 'package:i_bank/features/search/controller/search_controller.dart';

class ExchangeAteScreens extends StatelessWidget {
  const ExchangeAteScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ControllerSearch());
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(AppDimensions.padding24)),
          child: GestureDetector(
            onTap: ()=>Get.back(),
            child: Icon(
              Icons.arrow_back_ios,
              size: getHeight(AppDimensions.icon24),
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.exchangeRate.tr,
          fontWeight: FontWeight.w600,
          fontSize: getSp(AppDimensions.font20),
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
                  text: AppStrings.country.tr,
                  fontSize: AppDimensions.font16,
                  color: AppColors.backgroundDark.withValues(alpha: 0.3),
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.popinice,
                ),
                Spacer(),
                CustomText(
                  text: AppStrings.buy.tr,
                  fontSize: AppDimensions.font16,
                  color: AppColors.backgroundDark.withValues(alpha: 0.3),
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.popinice,
                ),
                SizedBox(width: getWidth(AppDimensions.space55)),
                CustomText(
                  text: AppStrings.sell.tr,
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
                itemCount: controller.exchangeRateList.length,
                itemBuilder: (context, index) {
                  final item = controller.exchangeRateList[index];
                  return Column(
                    children: [
                      Row(
                        children: [
                          CustomSvgIcon(
                            assetName: item['imagePath'],
                            height: getHeight(AppDimensions.imageHeight30),
                            width: getWidth(AppDimensions.imageWeight40),
                          ),
                          SizedBox(width: getWidth(AppDimensions.space16),),
                          CustomText(
                            text: item['title'],
                            fontSize: getSp(AppDimensions.font16),
                            fontWeight: FontWeight.w400,
                            color: AppColors.backgroundDark,
                          ),
                          Spacer(),
                          CustomText(
                            text: item['buy'],
                            fontSize: getSp(AppDimensions.font16),
                            fontWeight: FontWeight.w400,
                            color: AppColors.backgroundDark,
                          ),
                          SizedBox(width: getWidth(AppDimensions.space35)),
                          CustomText(
                            text: item['sell'],
                            fontSize: getSp(AppDimensions.font16),
                            fontWeight: FontWeight.w400,
                            color: AppColors.backgroundDark,
                          ),
                        ],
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
