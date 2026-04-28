import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/features/transfer/controller/transfer_controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class TransferConfirmScreens extends StatelessWidget {
  const TransferConfirmScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TransferController());
    return Scaffold(
      backgroundColor: AppColors.elevatedSurfaceLight,
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(AppDimensions.padding24)),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Icon(
              Icons.arrow_back_ios,
              size: getHeight(AppDimensions.icon24),
              color: AppColors.backgroundDark,
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.confirm.tr,
          fontSize: getSp(AppDimensions.font20),
          fontWeight: FontWeight.w600,
          color: AppColors.backgroundDark,
          fontFamily: AppFont.popinice,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding24),
            top: getHeight(AppDimensions.padding24),
            right: getWidth(AppDimensions.padding24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: AppStrings.confirmTransaction.tr,
                fontSize: getSp(AppDimensions.font12),
                fontFamily: AppFont.popinice,
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: getHeight(AppDimensions.space12)),
              CustomText(
                text: AppStrings.from.tr,
                fontSize: getSp(AppDimensions.font12),
                fontFamily: AppFont.popinice,
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: getHeight(AppDimensions.space8)),
              CustomTextField(
                controller: controller.fromController,
                hintText: "",
              ),
              SizedBox(height: getHeight(AppDimensions.space24)),
              CustomText(
                text: AppStrings.to.tr,
                fontSize: getSp(AppDimensions.font12),
                fontFamily: AppFont.popinice,
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: getHeight(AppDimensions.space8)),
              CustomTextField(
                controller: controller.toController,
                hintText: "",
              ),
              SizedBox(height: getHeight(AppDimensions.space24)),
              CustomText(
                text: AppStrings.cardNumber.tr,
                fontSize: getSp(AppDimensions.font12),
                fontFamily: AppFont.popinice,
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: getHeight(AppDimensions.space8)),
              CustomTextField(
                controller: controller.cardController,
                hintText: "",
              ),
              SizedBox(height: getHeight(AppDimensions.space24)),
              CustomText(
                text: AppStrings.transaction.tr,
                fontSize: getSp(AppDimensions.font12),
                fontFamily: AppFont.popinice,
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: getHeight(AppDimensions.space8)),
              CustomTextField(
                controller: controller.transactionController,
                hintText: "",
              ),

              SizedBox(height: getHeight(AppDimensions.space24)),
              CustomText(
                text: AppStrings.content.tr,
                fontSize: getSp(AppDimensions.font12),
                fontFamily: AppFont.popinice,
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: getHeight(AppDimensions.space8)),
              CustomTextField(
                controller: controller.contentSController,
                hintText: "",
              ),

              SizedBox(height: getHeight(AppDimensions.space24)),
              CustomText(
                text: AppStrings.amount.tr,
                fontSize: getSp(AppDimensions.font12),
                fontFamily: AppFont.popinice,
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: getHeight(AppDimensions.space8)),
              CustomTextField(
                controller: controller.amountSController,
                hintText: "",
              ),
              SizedBox(height: getHeight(AppDimensions.space24)),
              CustomText(
                text: AppStrings.getOtpToVerify.tr,
                fontSize: getSp(AppDimensions.font12),
                fontFamily: AppFont.popinice,
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: getHeight(AppDimensions.space8)),
              Obx(
                () => controller.isFingarprint.value
                    ? Center(
                        child: GestureDetector(
                          onTap: () {
                            _showCurrencyDialog(context);
                          },
                          child: CustomSvgIcon(
                            assetName: ImagePath.fingerprint,
                            height: getHeight(AppDimensions.imageHeight64),
                            width: getWidth(AppDimensions.imageWeight64),
                          ),
                        ),
                      )
                    : Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: CustomTextField(
                              controller: controller.otpController,
                              hintText: "OTP",
                            ),
                          ),
                          SizedBox(width: getWidth(AppDimensions.space12)),
                          Expanded(
                            child: Obx(
                              () => controller.isOtpSelect.value
                                  ? CustomButton(
                                      text: AppStrings.getOtp.tr,
                                      onPressed: () {
                                        controller.isFingarprint.value =
                                            !controller.isFingarprint.value;
                                      },
                                    )
                                  : CustomButton(
                                      color: AppColors.primaryLight.withValues(
                                        alpha: 0.1,
                                      ),
                                      text: AppStrings.getOtp.tr,
                                      onPressed: () {},
                                    ),
                            ),
                          ),
                        ],
                      ),
              ),
              SizedBox(height: getHeight(AppDimensions.space40)),
              Obx(
                () => controller.isTextSelect.value
                    ? CustomButton(
                        text: AppStrings.confirm.tr,
                        onPressed: () {
                          Get.toNamed(AppRoutes.transferSuccessfullyScreens);
                        },
                      )
                    : CustomButton(
                        color: AppColors.primaryLight.withValues(alpha: 0.1),
                        text: AppStrings.confirm.tr,
                        onPressed: () {},
                      ),
              ),
              SizedBox(height: getHeight(AppDimensions.space35),)
            ],
          ),
        ),
      ),
    );
  }

  void _showCurrencyDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Center(
          child: SingleChildScrollView(
            child: AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              content: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: getHeight(AppDimensions.space20)),
                  CustomSvgIcon(
                    assetName: ImagePath.fingerprint,
                    color: AppColors.red,
                  ),
                  SizedBox(height: getHeight(AppDimensions.space12)),
                  Padding(
                    padding: const EdgeInsets.only(left: 70, right: 70),
                    child: CustomText(
                      text: AppStrings.touchID.tr,
                      fontSize: getSp(AppDimensions.font16),
                      fontFamily: AppFont.sfPro,
                      fontWeight: FontWeight.bold,
                      color: AppColors.backgroundDark,
                    ),
                  ),
                  CustomText(
                    text: AppStrings.accessToThe.tr,
                    fontFamily: AppFont.sfProRegular,
                    fontWeight: FontWeight.w400,
                    color: AppColors.backgroundDark,
                  ),
                  SizedBox(height: getHeight(AppDimensions.space20)),
                  Divider(),
                  SizedBox(height: getHeight(AppDimensions.space12)),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: CustomText(
                      text: AppStrings.cancel.tr,
                      fontSize: getSp(AppDimensions.font18),
                      fontFamily: AppFont.sfPro,
                      color: AppColors.cancelTextColor,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.41,
                    ),
                  ),


                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
