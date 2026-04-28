import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/features/search/controller/search_controller.dart';

class LanguageScreens extends StatelessWidget {
  const LanguageScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ControllerSearch());
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(AppDimensions.padding24)),
          child: GestureDetector(
            onTap: ()=>Get.back(),
            child: Icon(
              Icons.arrow_back_ios,
              size: getHeight(AppDimensions.icon24),
              color: AppColors.backgroundDark,
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.language.tr,
          fontSize: getSp(AppDimensions.font20),
          color: AppColors.backgroundDark,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.popinice,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(getRadius(AppDimensions.padding24)),
        child: ListView.builder(
          itemCount: controller.languageList.length,
          itemBuilder: (context, index) {
            final item = controller.languageList[index];
            return Obx(
              () => Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.selectedIndex.value = index;
                    },
                    child: Row(
                      children: [
                        CustomSvgIcon(
                          assetName: item['ImagePath'],
                          height: getHeight(AppDimensions.imageHeight30),
                          width: getWidth(AppDimensions.imageWeight40),
                        ),
                        SizedBox(width: getWidth(AppDimensions.space12)),
                        controller.selectedIndex.value == index
                            ? CustomText(
                                text: item['title'],
                                fontSize: getSp(AppDimensions.font14),
                                color: AppColors.backgroundDark,
                                fontWeight: FontWeight.w400,
                                fontFamily: AppFont.popinice,
                              )
                            : CustomText(
                                text: item['title'],
                                fontSize: getSp(AppDimensions.font14),
                                color: AppColors.backgroundDark.withValues(
                                  alpha: 0.2,
                                ),
                                fontWeight: FontWeight.w400,
                                fontFamily: AppFont.popinice,
                              ),
                        Spacer(),
                        controller.selectedIndex.value == index
                            ? Padding(
                                padding: EdgeInsets.only(
                                  right: getWidth(AppDimensions.padding10),
                                ),
                                child: CustomSvgIcon(
                                  assetName: ImagePath.click,
                                  height: getHeight(
                                    AppDimensions.imageHeight20,
                                  ),
                                  width: getWidth(AppDimensions.imageWeight20),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ],
                    ),
                  ),
                  SizedBox(height: getHeight(AppDimensions.padding12)),
                  Divider(indent: 5.0, endIndent: 5.0),
                  SizedBox(height: getHeight(AppDimensions.padding20)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
