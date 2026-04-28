import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/core/widgets/custom_check_box.dart';
import 'package:i_bank/features/auth/controller/auth_Controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class SingUpOneScreens extends StatelessWidget {
  const SingUpOneScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());
    return Scaffold(
      backgroundColor: AppColors.primaryLight,
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsets.only(
            left: getWidth(AppDimensions.padding26),
            top: getWidth(AppDimensions.padding2),
          ),
          child:GestureDetector(
            onTap: (){
              Get.back();
            },
            child:  Icon(
              Icons.arrow_back_ios,
              size: getHeight(AppDimensions.font16),
              color: AppColors.elevatedSurfaceLight,
            ),
          )
        ),
        title: CustomText(
          text: AppStrings.singUps.tr,
          fontFamily: AppFont.popinice,
          fontWeight: FontWeight.bold,
          fontSize: getSp(AppDimensions.font20),
          lineHeight: 28,
          color: AppColors.elevatedSurfaceLight,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: getHeight(AppDimensions.padding16)),
        child: Container(
          height: getHeight(double.infinity),
          width: getWidth(double.infinity),
          decoration: BoxDecoration(
            borderRadius: BorderRadiusGeometry.only(
              topRight: Radius.circular(getRadius(AppDimensions.radius30)),
              topLeft: Radius.circular(getRadius(AppDimensions.radius30)),
            ),
            color: AppColors.elevatedSurfaceLight,
          ),
          child: Padding(
            padding: EdgeInsets.all(getHeight(AppDimensions.padding24)),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Align(
                    alignment: AlignmentGeometry.topLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: AppStrings.welcomeToUs.tr,
                          fontFamily: AppFont.popinice,
                          fontSize: getSp(AppDimensions.font24),
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryLight,
                          letterSpacing: 0,
                        ),
                        SizedBox(height: getHeight(AppDimensions.space4)),
                        CustomText(
                          text: AppStrings.newAccountCreate.tr,
                          fontSize: getSp(AppDimensions.font10),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.popinice,
                          color: AppColors.backgroundDark,
                          letterSpacing: 0,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: getHeight(AppDimensions.space48)),
                  CustomSvgIcon(
                    assetName: ImagePath.illustrationOne,
                    height: getHeight(AppDimensions.imageHeight165),
                    width: getWidth(AppDimensions.imageWeight213),
                  ),
                  SizedBox(height: getHeight(AppDimensions.space32)),
                  CustomTextField(
                    readOnly: false,
                    controller: controller.nameController,
                    hintText: AppStrings.name.tr,
                  ),
                  SizedBox(height: getHeight(AppDimensions.space20)),
                  CustomTextField(
                    readOnly: false,
                    controller: controller.textInputController,
                    hintText: AppStrings.textInput.tr,
                  ),
                  SizedBox(height: getHeight(AppDimensions.space20)),
                  CustomTextField(
                    readOnly: false,
                    controller: controller.passwordController,
                    hintText: AppStrings.password.tr,
                    suffixIcon: CustomSvgIcon(
                      assetName: ImagePath.arrowButton,
                      height: getHeight(AppDimensions.imageHeight16),
                      width: getWidth(AppDimensions.imageWeight16),
                    ),
                  ),
                  SizedBox(height: getHeight(AppDimensions.space12)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                        () => Padding(
                          padding: EdgeInsetsGeometry.only(top: getWidth(3)),
                          child: CustomCheckBox(
                            onTap: () {
                              print("kjhojhg");
                              controller.isCheckBox.value =
                                  !controller.isCheckBox.value;
                            },
                            height: getHeight(AppDimensions.height24),
                            weight: getWidth(AppDimensions.weight24),
                            wight: controller.isCheckBox.value ? 2.5 : 2,
                            color: controller.isCheckBox.value
                                ? AppColors.primaryLight
                                : AppColors.backgroundDark.withValues(alpha: 0.5),
                            imagePath: controller.isCheckBox.value
                                ? Center(
                                    child: Icon(
                                      Icons.check,
                                      color: AppColors.primaryLight,
                                      size: 25,
                                    ),
                                  )
                                : SizedBox(),
                          ),
                        ),
                      ),
                      SizedBox(width: getWidth(AppDimensions.weight10)),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppStrings.byCreateAnAccountYour.tr,
                                style:GoogleFonts.lato(
                                  fontSize: getSp(AppDimensions.font15),
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.backgroundDark,
                                  letterSpacing: 0.5
                                ),
                              ),
                              TextSpan(
                                text: AppStrings.teamAndConditions.tr,
                                style: GoogleFonts.poppins(
                                  fontSize: getSp(AppDimensions.font16),
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryLight,

                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: getHeight(AppDimensions.space32)),
                  Obx(
                    () => controller.isCheckBox.value
                        ? CustomButton(
                            color: AppColors.primaryLight,
                            text: AppStrings.singUps.tr,
                            onPressed: () {
                           Get.toNamed(AppRoutes.forgotPasswordScreens);
                            },
                          )
                        : CustomButton(
                            color: AppColors.primaryLight.withValues(
                              alpha: 0.1,
                            ),
                            text: AppStrings.singUps.tr,
                            onPressed: () {},
                          ),
                  ),
                  SizedBox(height: getHeight(AppDimensions.space32)),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      CustomText(
                        text: AppStrings.haveAnAccount.tr,
                        fontFamily: AppFont.popinice,
                        fontWeight: FontWeight.w300,
                        fontSize: getSp(AppDimensions.font12),
                        color: AppColors.backgroundDark,
                        letterSpacing: 0,
                      ),
                      CustomText(
                        text: AppStrings.singIns.tr,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppFont.popinice,
                        fontSize: getSp(AppDimensions.font12),
                        color: AppColors.primaryLight,
                        letterSpacing: 0,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
