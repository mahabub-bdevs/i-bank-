import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/core/widgets/custom_keyBord.dart';
import 'package:i_bank/features/auth/controller/auth_Controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class ForgotPasswordTwoScreens extends StatelessWidget {
  const ForgotPasswordTwoScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding14),
          ),
          child: Icon(
            Icons.arrow_back_ios,
            size: getHeight(AppDimensions.icon20),
          ),
        ),
        title: CustomText(
          text: AppStrings.forgotPasswords.tr,
          fontFamily: AppFont.popinice,
          fontSize: getSp(AppDimensions.font20),
          fontWeight: FontWeight.w600,
          color: AppColors.backgroundDark,
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        text: AppStrings.typeACode.tr,
                        fontWeight: FontWeight.w600,
                        fontSize: getSp(AppDimensions.font12),
                        color: AppColors.backgroundDark.withValues(alpha: 0.4),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space16)),
                      Row(
                        children: [
                          SizedBox(
                            width: getWidth(AppDimensions.weight175),
                            child: CustomTextField(
                              readOnly: true,
                              showCursor: true,
                              textInputType: TextInputType.none,
                              controller: controller.pinController,
                              hintText: AppStrings.code.tr,
                            ),
                          ),
                          SizedBox(width: getWidth(AppDimensions.space12)),
                          SizedBox(
                            width: getWidth(AppDimensions.weight130),
                            child: CustomButton(
                              text: AppStrings.resend.tr,
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: getHeight(AppDimensions.space24)),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: AppStrings.weTextedYouACode.tr,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                color: AppColors.backgroundDark.withValues(
                                  alpha: 0.4,
                                ),
                                fontSize: getSp(AppDimensions.font14),
                              ),
                            ),
                            TextSpan(
                              text: AppStrings.phoneNumber.tr,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryLight,
                                fontSize: getSp(AppDimensions.font14),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space12)),
                      CustomText(
                        text: AppStrings.thisCodeWill.tr,
                        fontFamily: AppFont.popinice,
                        fontWeight: FontWeight.w400,
                        color: AppColors.backgroundDark.withValues(alpha: 0.4),
                        fontSize: getSp(AppDimensions.font11),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space32)),
                      Obx(
                        () => controller.isPinButton.value
                            ? CustomButton(
                                text: AppStrings.changePassWord.tr,
                                onPressed: (){
                                  Get.toNamed(AppRoutes.changePasswordScreens);
                                },
                              )
                            : CustomButton(
                                text: AppStrings.changePassWord.tr,
                                color: AppColors.primaryLight.withValues(
                                  alpha: 0.1,
                                ),
                                onPressed: () {

                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              CustomText(
                text: AppStrings.changeYourPhone.tr,
                fontFamily: AppFont.popinice,
                fontSize: getSp(AppDimensions.font12),
                fontWeight: FontWeight.w600,
                color: AppColors.primaryLight,
              ),
              SizedBox(height: getHeight(AppDimensions.space12)),
              CustomNumKeyboard(
                onKeyTap: (val) {
                  controller.pinController.text += val;
                },
                onDeleteTap: () {
                  String currentText = controller.pinController.text;
                  if (currentText.isNotEmpty) {
                    controller.pinController.text = currentText.substring(
                      0,
                      currentText.length - 1,
                    );
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
