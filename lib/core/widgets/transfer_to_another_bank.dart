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

class TransferToAnotherBank extends StatelessWidget {
  const TransferToAnotherBank({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TransferController());
    return Padding(
      padding: EdgeInsets.only(right: getWidth(AppDimensions.padding24)),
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
              controller: controller.chooseBankController,
              hintText: AppStrings.chooseBank.tr,
              suffixIcon: GestureDetector(
                onTap: () {
                  _showBankDialog(context, controller);
                },
                child: Icon(
                  Icons.keyboard_arrow_down,
                  size: getHeight(AppDimensions.icon24),
                  color: AppColors.backgroundDark.withValues(alpha: 0.4),
                ),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),
            CustomTextField(
              keyboardType: TextInputType.number,
              controller: controller.chooseBranchController,
              hintText: AppStrings.chooseBranch.tr,
              suffixIcon: Icon(
                Icons.keyboard_arrow_down,
                size: getHeight(AppDimensions.icon24),
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),
            CustomTextField(
              keyboardType: TextInputType.number,
              controller: controller.nameAnotherController,
              hintText: AppStrings.name.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),
            CustomTextField(
              keyboardType: TextInputType.number,
              controller: controller.cardNumberAnotherController,
              hintText: AppStrings.cardNumber.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),
            CustomTextField(
              keyboardType: TextInputType.number,
              onChanged: (value) {
                controller.convertAnotherAmount(value);
              },
              controller: controller.amountAnotherController,
              hintText: AppStrings.amount.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space8)),
            Obx(
              () => Align(
                alignment: AlignmentGeometry.centerStart,
                child: CustomText(
                  text: controller.amountInAnotherWords.value.isNotEmpty
                      ? "${controller.amountInAnotherWords.value.capitalizeFirst} dollars"
                      : "",
                  fontSize: getSp(AppDimensions.font12),
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.popinice,
                  color: AppColors.primaryLight,
                ),
              ),
            ),
            Obx(
              () => controller.amountInAnotherWords.value.isNotEmpty
                  ? SizedBox(height: getHeight(AppDimensions.space24))
                  : SizedBox(),
            ),

            CustomTextField(
              keyboardType: TextInputType.number,
              controller: controller.noteAnotherController,
              hintText: AppStrings.note.tr,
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
                Obx(
                  () =>controller.isCheckBox.value? CustomText(
                    text: AppStrings.saveToDirectory.tr,
                    fontWeight: FontWeight.w400,
                    fontSize: getSp(AppDimensions.font12),
                    fontFamily: AppFont.popinice,
                    color: AppColors.primaryLight,
                    letterSpacing: 0,
                  ):CustomText(
                    text: AppStrings.saveToDirectory.tr,
                    fontWeight: FontWeight.w400,
                    fontSize: getSp(AppDimensions.font12),
                    fontFamily: AppFont.popinice,
                    color: AppColors.backgroundDark.withValues(alpha: 0.9),
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(AppDimensions.space32)),
            Obx(
              () => controller.isCheckBox.value
                  ? CustomButton(
                      text: AppStrings.confirm.tr,
                      onPressed: () {
                        Get.toNamed(AppRoutes.transferAnotherConfirmScreens);
                      },
                    )
                  : CustomButton(
                      color: AppColors.primaryLight.withValues(alpha: 0.07),
                      text: AppStrings.confirm.tr,
                      onPressed: () {},
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBankDialog(BuildContext context, controller) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Choose beneficiary bank",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                TextField(
                  decoration: InputDecoration(
                    hintText: "Search",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                Flexible(
                  child: SizedBox(
                    width: double.maxFinite,
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: controller.bankList.length,
                      separatorBuilder: (context, index) => const Divider(),
                      itemBuilder: (context, index) {
                        String bankName = controller.bankList[index];
                        return ListTile(
                          title: CustomText(
                            text: bankName,
                            fontSize: getSp(AppDimensions.font16),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.popinice,
                            color: AppColors.backgroundDark.withValues(
                              alpha: 0.4,
                            ),
                          ),
                          trailing:
                              controller.chooseAccountController.text ==
                                  bankName
                              ? Icon(
                                  Icons.check,
                                  color: Colors.indigo,
                                  size: 18,
                                )
                              : null,
                          onTap: () => controller.onBankSelect(bankName),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
