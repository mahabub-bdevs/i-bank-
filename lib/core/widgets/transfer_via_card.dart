import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/theme/app_colors.dart';
import 'package:i_bank/core/theme/app_dimensions.dart';
import 'package:i_bank/core/utils/app_size_class.dart';
import 'package:i_bank/core/utils/app_strings.dart';
import 'package:i_bank/core/widgets/custom_button.dart';
import 'package:i_bank/core/widgets/custom_check_box.dart';
import 'package:i_bank/core/widgets/custom_text.dart';
import 'package:i_bank/core/widgets/custom_text_field.dart';
import 'package:i_bank/features/transfer/controller/transfer_controller.dart';
import 'package:i_bank/routes/app_routes.dart';
class TransferViaCard extends StatelessWidget {
  const TransferViaCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TransferController());
    return     Padding(
      padding: EdgeInsets.only(
        right: getWidth(AppDimensions.padding24),
      ),
      child: Container(
        padding: EdgeInsetsGeometry.only(
          top: getHeight(AppDimensions.padding24),
          left: getWidth(AppDimensions.padding16),
          right: getWidth(AppDimensions.padding16),
          bottom: getHeight(AppDimensions.padding16),
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.radius16),
          color: AppColors.elevatedSurfaceLight,
        ),
        child: Column(
          children: [
            CustomTextField(
              controller: controller.nameController,
              hintText: AppStrings.name.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),
            CustomTextField(
              keyboardType: TextInputType.number,
              controller: controller.cardController,
              hintText: AppStrings.cardNumber.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),
            CustomTextField(
              keyboardType: TextInputType.number,
              controller: controller.amountSController,
              hintText: AppStrings.amount.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),
            CustomTextField(
              keyboardType: TextInputType.number,
              onChanged: (value) {
                controller.convertAmount(value);
              },
              controller: controller.contentController,
              hintText: AppStrings.content.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space8)),
            Obx(
                  () => Align(
                alignment: AlignmentGeometry.centerStart,
                child: CustomText(
                  text: controller.amountInWords.value.isNotEmpty
                      ? "${controller.amountInWords.value.capitalizeFirst} dollars"
                      : "",
                  fontSize: getSp(AppDimensions.font12),
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.popinice,
                  color: AppColors.primaryLight,
                ),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space16)),
            Row(
              children: [
                Obx(
                      () => controller.isCheckBox.value
                      ? CustomCheckBox(
                    color: AppColors.primaryLight,
                    wight: 2.5,
                    imagePath: Icon(
                      Icons.done_outlined,
                      color: AppColors.primaryLight,
                      size: getHeight(AppDimensions.icon16),
                    ),
                    height: 25,
                    onTap: () {
                      controller.isCheckBox.value =
                      !controller.isCheckBox.value;
                    },
                  )
                      : CustomCheckBox(
                    height: 25,
                    onTap: () {
                      controller.isCheckBox.value =
                      !controller.isCheckBox.value;
                    },
                  ),
                ),
                SizedBox(width: getWidth(AppDimensions.space12)),
                CustomText(
                  text: AppStrings.saveToDirectory.tr,
                  fontWeight: FontWeight.w400,
                  fontSize: getSp(AppDimensions.font12),
                  fontFamily: AppFont.popinice,
                  color: AppColors.backgroundDark.withValues(
                    alpha: 0.9,
                  ),
                  letterSpacing: 0,
                ),
              ],
            ),
            SizedBox(height: getHeight(AppDimensions.space32)),
            Obx(
                  () => controller.isCheckBox.value
                  ? CustomButton(
                text: AppStrings.confirm.tr,
                onPressed: () {
                  Get.toNamed(AppRoutes.transferConfirmScreens);
                },
              )
                  : CustomButton(
                color: AppColors.primaryLight.withValues(
                  alpha: 0.07,
                ),
                text: AppStrings.confirm.tr,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
