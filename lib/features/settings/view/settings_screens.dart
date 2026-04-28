import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/features/settings/controller/settings_controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class SettingsScreens extends StatelessWidget {
  const SettingsScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());
    return Scaffold(
      backgroundColor: AppColors.primaryLight,
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding24),
          ),
          child: Icon(
            Icons.arrow_back_ios,
            size: getHeight(AppDimensions.icon24),
            color: AppColors.elevatedSurfaceLight,
          ),
        ),
        title: CustomText(
          text: AppStrings.setting.tr,
          fontFamily: AppFont.popinice,
          color: AppColors.elevatedSurfaceLight,
          fontWeight: FontWeight.w600,
          fontSize: getSp(AppDimensions.font20),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.only(
          top: getHeight(AppDimensions.padding80),
        ),
        child: Align(
          alignment: AlignmentGeometry.bottomCenter,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: getWidth(double.infinity),
                decoration: BoxDecoration(
                  color: AppColors.elevatedSurfaceLight,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(
                      getRadius(AppDimensions.radius32),
                    ),
                    topLeft: Radius.circular(getRadius(AppDimensions.radius32)),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.only(
                    top: getHeight(AppDimensions.padding120),
                    left: getWidth(AppDimensions.padding24),
                    //right: getWidth(AppDimensions.padding24),
                  ),

                  child: ListView.builder(
                    itemCount: controller.settingItem.length,
                    itemBuilder: (context, index) {
                      final item = controller.settingItem[index];
                      return ListTile(
                        onTap: () {
                          if (index == 2) {
                            Get.toNamed(AppRoutes.languageScreens);
                          }
                          if (index == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                showCloseIcon: true,
                                duration: Duration(seconds: 1),
                                content: Text('Not Working'),
                              ),
                            );
                          }
                          if (index == 1) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Not Working")),
                            );
                          }
                          if (index == 3) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Not Working")),
                            );
                          }
                          if (index == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Not Working")),
                            );
                          }
                        },
                        title: CustomText(
                          text: item['title'],
                          fontSize: getSp(AppDimensions.font12),
                          color: AppColors.backgroundDark,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.popinice,
                        ),
                        trailing: index == 4
                            ? CustomText(
                                text: item['action'],
                                fontSize: getSp(AppDimensions.font12),
                                fontFamily: AppFont.popinice,
                                fontWeight: FontWeight.w400,
                                color: AppColors.backgroundDark.withValues(
                                  alpha: 0.4,
                                ),
                              )
                            : Icon(item['action']),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: -70,
                left: 170,
                child: Column(
                  children: [
                    Container(
                      height: getHeight(AppDimensions.imageHeight110),
                      width: getWidth(AppDimensions.imageWeight110),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryLight,
                        image: DecorationImage(
                          image: AssetImage(ImagePath.person),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: getHeight(AppDimensions.space12)),
                    CustomText(
                      text: "Push Puttichai",
                      fontSize: getSp(AppDimensions.font16),
                      fontWeight: FontWeight.w600,
                      fontFamily: AppFont.popinice,
                      color: AppColors.primaryLight,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
