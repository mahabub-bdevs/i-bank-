import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/routes/app_routes.dart';

class ChangePasswordTwoScreens extends StatelessWidget {
  const ChangePasswordTwoScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.space20),
          ),

          child: Icon(
            Icons.arrow_back_ios,
            size: getHeight(AppDimensions.icon24),
            color: AppColors.backgroundDark,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.only(
          top: getHeight(AppDimensions.padding24),
          left: getWidth(AppDimensions.padding24),
          right: getWidth(AppDimensions.padding24),
        ),
        child: SizedBox(
          width: getWidth(double.infinity),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomSvgIcon(
                assetName: ImagePath.illustrationPerson,
                height: getHeight(AppDimensions.imageHeight213),
                width: getWidth(double.infinity),
              ),
              SizedBox(height: getHeight(AppDimensions.space32)),
              CustomText(
                text: AppStrings.changePasswordSuccess.tr,
                fontSize: getSp(AppDimensions.font16),
                color: AppColors.primaryLight,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: getHeight(AppDimensions.space24)),
              CustomText(
                text: AppStrings.youHaveSuccess.tr,
                fontSize: getSp(AppDimensions.font14),
                color: AppColors.backgroundDark.withValues(alpha: 0.8),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: getHeight(AppDimensions.space32),),
              CustomButton(text: AppStrings.ok.tr, onPressed: (){
                Get.toNamed(AppRoutes.mainScreens);
              })
            ],
          ),
        ),
      ),
    );
  }
}
