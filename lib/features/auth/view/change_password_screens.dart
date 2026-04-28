import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/features/auth/controller/auth_Controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class ChangePasswordScreens extends StatelessWidget {
  const ChangePasswordScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding14),
          ),
          child: GestureDetector(
            onTap: (){
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              size: getHeight(AppDimensions.icon20),
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.changePassWord.tr,
          fontFamily: AppFont.popinice,
          fontSize: getSp(AppDimensions.font20),
          fontWeight: FontWeight.w600,
          color: AppColors.backgroundDark,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(
              top: getHeight(AppDimensions.padding24),
              left: getWidth(AppDimensions.padding24),
              right: getWidth(AppDimensions.padding24),
            ),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsetsGeometry.all(
                    getRadius(AppDimensions.padding20),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.radius16),
                    ),
                    color: AppColors.elevatedSurfaceLight,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      CustomText(
                        text: AppStrings.typeYourNewPass.tr,
                        fontWeight: FontWeight.w600,
                        fontSize: getSp(AppDimensions.font12),
                        color: AppColors.backgroundDark.withValues(alpha: 0.4),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space8)),
                      Obx(
                        () => CustomTextField(
                          isPassword: controller.isNewPassword.value,
                          controller: controller.nameController,
                          hintText: "",
                          suffixIcon: GestureDetector(
                            onTap: () {
                              controller.isNewPassword.value =
                                  !controller.isNewPassword.value;
                            },
                            child: CustomSvgIcon(
                              assetName: ImagePath.visibilityIcon,
                              height: getHeight(AppDimensions.imageHeight20),
                              width: getWidth(AppDimensions.imageWeight20),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space20)),
                      CustomText(
                        text: AppStrings.confirmPassword.tr,
                        fontWeight: FontWeight.w600,
                        fontSize: getSp(AppDimensions.font12),
                        color: AppColors.backgroundDark.withValues(alpha: 0.4),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space8)),
                      Obx(
                        () => CustomTextField(
                          isPassword: controller.isPassword.value,
                          controller: controller.passwordController,
                          hintText: "",
                          suffixIcon: GestureDetector(
                            onTap: () {
                              controller.isPassword.value =
                                  !controller.isPassword.value;
                            },
                            child: CustomSvgIcon(
                              assetName: ImagePath.visibilityIcon,
                              height: getHeight(AppDimensions.imageHeight20),
                              width: getWidth(AppDimensions.imageWeight20),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space64)),

                      CustomButton(
                        text: AppStrings.changePassWord.tr,
                        onPressed: () {
                          Get.toNamed(AppRoutes.changePasswordTwoScreens);

                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
