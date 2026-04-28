import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/theme/app_colors.dart';
import 'package:i_bank/core/theme/app_dimensions.dart';
import 'package:i_bank/core/utils/app_images.dart';
import 'package:i_bank/core/utils/app_size_class.dart';
import 'package:i_bank/core/utils/app_strings.dart';
import 'package:i_bank/core/widgets/custom_app_bar.dart';
import 'package:i_bank/core/widgets/custom_button.dart';
import 'package:i_bank/core/widgets/custom_svg_icon.dart';
import 'package:i_bank/core/widgets/custom_text.dart';
import 'package:i_bank/core/widgets/custom_text_field.dart';
import 'package:i_bank/features/transfer/controller/transfer_controller.dart';
import 'package:i_bank/routes/app_routes.dart';

//
//
//
class TransferAnotherConfirmScreens extends StatelessWidget {
  const TransferAnotherConfirmScreens({super.key});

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
                text: AppStrings.beneficiaryBank.tr,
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
                text: AppStrings.note.tr,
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
              Row(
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
              SizedBox(height: getHeight(AppDimensions.space40)),
              Obx(
                () => controller.isTextSelect.value
                    ? CustomButton(
                        text: AppStrings.confirm.tr,
                        onPressed: () {
                          //           Get.toNamed(AppRoutes.transferSuccessfullyScreens);
                        },
                      )
                    : CustomButton(
                        color: AppColors.primaryLight.withValues(alpha: 0.1),
                        text: AppStrings.confirm.tr,
                        onPressed: () {},
                      ),
              ),
              SizedBox(height: getHeight(AppDimensions.space35)),
            ],
          ),
        ),
      ),
    );
  }
}
