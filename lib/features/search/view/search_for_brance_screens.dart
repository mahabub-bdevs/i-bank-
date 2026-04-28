import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/features/search/controller/search_controller.dart';

class SearchForBranceScreens extends StatelessWidget {
  const SearchForBranceScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ControllerSearch());
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding24),
          ),
          child: GestureDetector(
            onTap: (){
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              size: getHeight(AppDimensions.icon24),
              color: AppColors.backgroundDark,
            ),
          ),
        ),
        title: CustomText(
          text: AppStrings.branch.tr,
          fontSize: getSp(AppDimensions.font20),
          color: AppColors.backgroundDark,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.popinice,
        ),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              width: getWidth(size.width),
              height: getHeight(size.height),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(ImagePath.mapImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: Expanded(
                child: Align(
                  alignment: AlignmentGeometry.bottomEnd,
                  child: Container(
                    height: getHeight(AppDimensions.containerHeight420),
                    padding: EdgeInsets.symmetric(
                      horizontal: getWidth(AppDimensions.padding24),
                      vertical: getHeight(AppDimensions.padding6),
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(AppDimensions.radius50),
                        topRight: Radius.circular(AppDimensions.radius50),
                      ),
                      color: AppColors.elevatedSurfaceLight,
                    ),

                    child: Column(
                      children: [
                        Align(
                          alignment: AlignmentGeometry.topCenter,
                          child: Container(
                            height: getHeight(AppDimensions.containerHeight6),
                            width: getWidth(AppDimensions.containerWeight38),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                getRadius(AppDimensions.radius100),
                              ),
                              color: AppColors.backgroundDark.withValues(
                                alpha: 0.1,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: getHeight(AppDimensions.radius16)),
                        CustomTextField(
                          hintColor: AppColors.backgroundDark,
                          suffixIcon: CustomSvgIcon(
                            assetName: ImagePath.crossIcon,
                            height: getHeight(AppDimensions.imageHeight20),
                            width: getWidth(AppDimensions.imageWeight20),
                          ),
                          prefixIcon: CustomSvgIcon(
                            assetName: ImagePath.searchIcon,
                            height: getHeight(AppDimensions.imageHeight16),
                            width: getWidth(AppDimensions.imageWeight16),
                          ),
                          controller: controller.searchController,
                          hintText: AppStrings.bank.tr,
                        ),

                        SizedBox(height: getHeight(AppDimensions.space32)),
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: controller.branchList.length,
                          itemBuilder: (context, index) {
                            final item = controller.branchList[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        item['icon'],
                                        color: AppColors.primaryLight,
                                        size: getHeight(AppDimensions.icon24),
                                      ),
                                      SizedBox(width: 10),
                                      CustomText(
                                        text: item['title'],
                                        fontSize: getSp(AppDimensions.font16),
                                        fontFamily: AppFont.popinice,
                                        color: AppColors.backgroundDark,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      const Spacer(),
                                      CustomText(
                                        text: item['action'],
                                        fontSize: getSp(AppDimensions.font12),
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.backgroundDark
                                            .withValues(alpha: 0.4),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: getHeight(AppDimensions.space10),
                                  ),
                                  Divider(
                                    indent: 15.0,
                                    endIndent: 15.0,
                                    color: AppColors.backgroundDark.withValues(
                                      alpha: 0.1,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
