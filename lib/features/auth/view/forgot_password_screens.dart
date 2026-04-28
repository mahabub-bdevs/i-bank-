import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/core/widgets/custom_keyBord.dart';
import 'package:i_bank/features/auth/controller/auth_Controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class ForgotPasswordScreens extends StatelessWidget {
  const ForgotPasswordScreens({super.key});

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
              size: getHeight(AppDimensions.icon24),
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.forgotPasswords.tr,
          fontFamily: AppFont.popinice,
          fontSize: getSp(AppDimensions.font20),
          color: AppColors.backgroundDark,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: getHeight(AppDimensions.padding24),
              right: getWidth(AppDimensions.padding24),
              top: getHeight(AppDimensions.padding24),
              bottom: getHeight(AppDimensions.padding26),
            ),
            child: Column(
              children: [
                Container(
                  width: getWidth(double.infinity),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.radius16),
                    ),
                    color: AppColors.elevatedSurfaceLight,
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: getWidth(AppDimensions.padding16),
                      right: getWidth(AppDimensions.padding16),
                      top: getHeight(AppDimensions.padding16),
                      bottom: getHeight(AppDimensions.padding16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: AppStrings.typeYourPhone.tr,
                          color: AppColors.backgroundDark.withValues(
                            alpha: 0.4,
                          ),
                        ),
                        SizedBox(height: getHeight(AppDimensions.space16)),
                        CustomTextField(
                          readOnly: true,
                          showCursor: true,
                          textInputType: TextInputType.none,
                          controller: controller.phoneController,
                          hintText: "(+84)",
                          //  prefixedText: "(+84)",
                        ),
                        SizedBox(height: getHeight(AppDimensions.space24)),
                        CustomText(
                          text: AppStrings.weTextedYou.tr,
                          color: AppColors.backgroundDark,
                          fontFamily: AppFont.popinice,
                          fontSize: getSp(AppDimensions.font14),
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(height: getHeight(AppDimensions.space24)),
                        Obx(
                          () => controller.isPassWordButton.value
                              ? CustomButton(
                                  color: AppColors.primaryLight,
                                  text: AppStrings.send.tr,
                                  onPressed: () {
                                    // Get.toNamed(AppRoutes.singUpOneScreens);
                                    Get.toNamed(AppRoutes.mainScreens);
                                  },
                                )
                              : CustomButton(
                                  color: AppColors.primaryLight.withValues(
                                    alpha: 0.1,
                                  ),
                                  text: AppStrings.send.tr,
                                  onPressed: () {},
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: AlignmentGeometry.centerEnd,
            child: CustomNumKeyboard(
              onKeyTap: (val) {
                controller.phoneController.text += val;
              },
              onDeleteTap: () {
                String currentText = controller.phoneController.text;
                if (currentText.isNotEmpty) {
                  controller.phoneController.text = currentText.substring(
                    0,
                    currentText.length - 1,
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
