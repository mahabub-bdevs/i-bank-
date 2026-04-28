import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/core/widgets/exchange_custom_textFiled.dart';
import 'package:i_bank/features/search/controller/search_controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class ExchangeScreens extends StatelessWidget {
  const ExchangeScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ControllerSearch());
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding24),
          ),
          child: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              size: getHeight(AppDimensions.icon20),
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.exchange.tr,
          fontSize: AppDimensions.font20,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.popinice,
          color: AppColors.backgroundDark,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: getWidth(AppDimensions.padding24),
            right: getWidth(AppDimensions.padding24),
            top: getHeight(AppDimensions.padding24),
          ),
          child: SizedBox(
            width: getWidth(double.infinity),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomSvgIcon(
                  assetName: ImagePath.exchangePick,
                  height: getHeight(AppDimensions.imageHeight225),
                ),
                SizedBox(height: getHeight(AppDimensions.space32)),
                Container(
                  padding: EdgeInsetsGeometry.only(
                    top: getHeight(AppDimensions.padding24),
                    left: getWidth(AppDimensions.padding16),
                    right: getWidth(AppDimensions.padding16),
                    bottom: getHeight(AppDimensions.padding16),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.radius32),
                    ),
                    color: AppColors.elevatedSurfaceLight,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Align(
                        alignment: AlignmentGeometry.topStart,
                        child: CustomText(
                          text: AppStrings.from.tr,
                          fontFamily: AppFont.popinice,
                          fontSize: getSp(AppDimensions.font12),
                          color: AppColors.backgroundDark.withValues(
                            alpha: 0.4,
                          ),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      ExchangeCustomTextfiled(
                        textController: controller.amountController,
                      ),
                      SizedBox(height: getHeight(AppDimensions.space24)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.arrow_downward,
                            size: getHeight(AppDimensions.icon32),
                            color: AppColors.primaryLight,
                          ),
                          Icon(
                            Icons.arrow_upward,
                            size: getHeight(AppDimensions.icon32),
                            color: AppColors.red,
                          ),
                        ],
                      ),
                      SizedBox(height: getHeight(AppDimensions.space8)),
                      Align(
                        alignment: AlignmentGeometry.topStart,
                        child: CustomText(
                          text: AppStrings.to.tr,
                          fontFamily: AppFont.popinice,
                          fontSize: getSp(AppDimensions.font12),
                          color: AppColors.backgroundDark.withValues(
                            alpha: 0.4,
                          ),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: AppDimensions.space8),
                      ExchangeCustomTextfiled(
                        textController: controller.amountToController,
                      ),
                      SizedBox(height: getHeight(AppDimensions.space64)),
                      Obx(
                        () => controller.istextButtonButton.value
                            ? CustomButton(
                                text: AppStrings.exchange.tr,
                                onPressed: () {
                                  Get.toNamed(AppRoutes.transferScreens);
                                },
                              )
                            : CustomButton(
                                text: AppStrings.exchange.tr,
                                onPressed: () {},
                                color: AppColors.primaryLight.withValues(
                                  alpha: 0.1,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
