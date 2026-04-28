import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/features/message/contoller/message_controller.dart';
import 'package:i_bank/routes/app_routes.dart';

class MessageScreens extends StatelessWidget {
  const MessageScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MessageController());
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(AppDimensions.padding24)),
          child: Icon(
            Icons.arrow_back_ios,
            size: getHeight(AppDimensions.icon24),
            color: AppColors.backgroundDark,
          ),
        ),
        title: CustomText(
          text: AppStrings.message.tr,
          fontSize: getSp(AppDimensions.font20),
          fontWeight: FontWeight.w600,
          color: AppColors.backgroundDark,
          fontFamily: AppFont.popinice,
        ),
      ),

      body: Padding(
        padding: EdgeInsets.only(
          left: getWidth(AppDimensions.padding24),
          right: getWidth(AppDimensions.padding24),
          top: getHeight(AppDimensions.padding24),
        ),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: controller.messageList.length,
          itemBuilder: (context, index) {
            final item = controller.messageList[index];
            return Padding(
              padding: EdgeInsets.only(
                bottom: getHeight(AppDimensions.padding20),
              ),
              child: GestureDetector(
                onTap: (){
                  if(index==0){
                    Get.toNamed(AppRoutes.messageInputScreens);
                  }
                },
                child: Container(
                  padding: EdgeInsetsGeometry.only(
                    top: getHeight(AppDimensions.padding8),
                    bottom: getHeight(AppDimensions.padding8),
                    left: getWidth(AppDimensions.padding12),
                    right: getWidth(AppDimensions.padding12),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.radius16),
                    ),
                    color: AppColors.elevatedSurfaceLight,
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        height: getHeight(45),
                        width: getWidth(45),
                        child: CustomSvgIcon(
                          assetName: item['leading'],
                          height: getHeight(AppDimensions.imageHeight40),
                          width: getWidth(AppDimensions.imageWeight40),
                          boxFit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: getWidth(AppDimensions.space12)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CustomText(
                                  text: item['title'],
                                  fontSize: getSp(AppDimensions.font16),
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.popinice,
                                  color: AppColors.backgroundDark,
                                ),

                                Spacer(),
                                CustomText(
                                  text: item['action'],
                                  fontSize: getSp(AppDimensions.font12),
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.popinice,
                                  color: AppColors.backgroundDark.withValues(alpha: 0.4),
                                ),
                              ],
                            ),
                            CustomText(
                              text: item['subTitle'],
                              fontSize: getSp(AppDimensions.font12),
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFont.popinice,
                              color: AppColors.backgroundDark.withValues(
                                alpha: 0.2,
                              ),
                              letterSpacing: 0,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
