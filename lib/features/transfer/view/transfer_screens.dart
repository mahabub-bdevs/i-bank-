import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/core/widgets/custom_check_box.dart';
import 'package:i_bank/core/widgets/transfer_to_another_bank.dart';
import 'package:i_bank/core/widgets/transfer_via_card.dart';
import 'package:i_bank/features/search/controller/search_controller.dart';
import 'package:i_bank/features/transfer/controller/transfer_controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class TransferScreens extends StatelessWidget {
  const TransferScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TransferController());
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
              color: AppColors.backgroundDark,
              size: getHeight(AppDimensions.icon24),
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.transfer.tr,
          fontSize: getSp(AppDimensions.font20),
          color: AppColors.backgroundDark,
          fontFamily: AppFont.popinice,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.only(
          left: getWidth(AppDimensions.padding24),
          top: getHeight(AppDimensions.padding24),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(
                  right: getWidth(AppDimensions.padding24),
                ),
                child: CustomTextField(
                  controller: controller.chooseAccountController,
                  hintText: AppStrings.chooseAccount.tr,
                  suffixIcon: Icon(Icons.unfold_more),
                ),
              ),
              SizedBox(height: getHeight(AppDimensions.space4)),
              Padding(
                padding: EdgeInsets.only(
                  left: getWidth(AppDimensions.padding16),
                ),
                child: CustomText(
                  text: "Available balance : 10,000\$",
                  fontFamily: AppFont.popinice,
                  fontSize: getSp(AppDimensions.font12),
                  color: AppColors.primaryLight,
                ),
              ),
              SizedBox(height: getHeight(AppDimensions.space32)),
              CustomText(
                text: AppStrings.chooseTransaction.tr,
                fontSize: getSp(AppDimensions.font12),
                color: AppColors.backgroundDark.withValues(alpha: 0.4),
                fontFamily: AppFont.popinice,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: getHeight(AppDimensions.space16)),
              SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.transferItemList.length,
                  itemBuilder: (context, index) {
                    final item = controller.transferItemList[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        onTap: () {
                          controller.selectedCard.value = index;
                        },
                        child: Obx(
                          () => Container(
                            padding: EdgeInsetsGeometry.only(
                              left: getWidth(AppDimensions.padding16),
                              top: getHeight(AppDimensions.padding16),
                              bottom: getHeight(AppDimensions.padding10),
                              right: getWidth(AppDimensions.padding12),
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                getRadius(AppDimensions.radius16),
                              ),
                              color: index == 0
                                  ? controller.selectedCard.value == index
                                        ? AppColors.primaryLight
                                        : AppColors.backgroundDark.withValues(
                                            alpha: 0.1,
                                          )
                                  : controller.selectedCard.value == index
                                  ? Color(0xFFFFAF2A)
                                  : AppColors.backgroundDark.withValues(
                                      alpha: 0.1,
                                    ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomSvgIcon(
                                  assetName: item['imagePath'],
                                  height: getHeight(
                                    AppDimensions.imageHeight28,
                                  ),
                                  width: getWidth(AppDimensions.imageWeight28),
                                ),
                                SizedBox(
                                  height: getHeight(AppDimensions.space10),
                                ),
                                CustomText(
                                  text: item['text'],
                                  fontSize: getSp(AppDimensions.font12),
                                  color: AppColors.elevatedSurfaceLight,
                                  fontFamily: AppFont.popinice,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: getHeight(AppDimensions.space40)),
              Row(
                children: [
                  CustomText(
                    text: AppStrings.chooseBeneficiary.tr,
                    fontSize: getSp(AppDimensions.font12),
                    color: AppColors.backgroundDark.withValues(alpha: 0.4),
                    fontWeight: FontWeight.w400,
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                      right: getWidth(AppDimensions.padding24),
                    ),
                    child: CustomText(
                      text: AppStrings.findBeneficiary.tr,
                      fontSize: getSp(AppDimensions.font12),
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryLight,
                    ),
                  ),
                ],
              ),
              SizedBox(height: getHeight(AppDimensions.space12)),
              SizedBox(
                height: getHeight(AppDimensions.containerHeight140),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.personCard.length,
                  itemBuilder: (context, index) {
                    final item = controller.personCard[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        left: getWidth(AppDimensions.padding16),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          controller.personSelect.value = index;
                        },
                        child: Obx(
                          () => Container(
                            padding: EdgeInsetsGeometry.only(
                              top: getHeight(AppDimensions.padding16),
                              left: getWidth(AppDimensions.padding20),
                              right: getWidth(AppDimensions.padding20),
                              bottom: getHeight(AppDimensions.padding16),
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                getRadius(AppDimensions.radius16),
                              ),
                              color: controller.personSelect.value == index
                                  ? AppColors.primaryLight
                                  : AppColors.elevatedSurfaceLight,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  height: getHeight(
                                    AppDimensions.containerHeight60,
                                  ),
                                  width: getWidth(
                                    AppDimensions.containerWeight60,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.backgroundDark.withValues(
                                      alpha: 0.2,
                                    ),
                                    shape: BoxShape.circle,
                                    image: index == 0
                                        ? DecorationImage(
                                            image: AssetImage(
                                              item['imagePath'],
                                            ),
                                            //fit: BoxFit.cover,
                                          )
                                        : DecorationImage(
                                            image: AssetImage(
                                              item['imagePath'],
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                ),
                                SizedBox(
                                  height: getHeight(AppDimensions.padding12),
                                ),
                                index == 0
                                    ? SizedBox()
                                    : CustomText(
                                        text: item['name'],
                                        color:
                                            controller.personSelect.value ==
                                                index
                                            ? AppColors.elevatedSurfaceLight
                                            : AppColors.backgroundDark,
                                        fontSize: getSp(AppDimensions.font14),
                                        fontFamily: AppFont.popinice,
                                        fontWeight: FontWeight.w500,
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Updated Screens
              SizedBox(height: getHeight(AppDimensions.space32)),
              Obx(() {
                switch (controller.selectedCard.value) {
                  case 0:
                    return TransferViaCard();

                  case 1:
                    return Column(
                      children: [
                        CustomTextField(
                          controller: controller.nameController,
                          hintText: "Account Name",
                        ),
                        SizedBox(height: getHeight(AppDimensions.space24)),
                        CustomTextField(
                          controller: controller.amountSController,
                          hintText: "Amount",
                        ),
                      ],
                    );

                  case 2:
                    return TransferToAnotherBank();

                  default:
                    return SizedBox();
                }
              }),
              SizedBox(height: getHeight(AppDimensions.space24)),
            ],
          ),
        ),
      ),
    );
  }
}
