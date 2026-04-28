import 'package:flutter/material.dart';
import 'package:i_bank/core/core.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:get/get.dart';
import 'package:i_bank/features/home/controller/homeController.dart';
import 'package:i_bank/routes/app_routes.dart';

class HomeScreens extends StatelessWidget {
  const HomeScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Homecontroller());

    return Scaffold(
      backgroundColor: AppColors.primaryLight,
      appBar: CustomAppBar(
        leadingWidth: 90.0,
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding20),
          ),
          child: Container(
            height: getHeight(AppDimensions.containerWeight50),
            width: getWidth(AppDimensions.containerWeight50),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(ImagePath.person),
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
        ),
        title: CustomText(
          text: "Hi, Push Puttichai",
          color: AppColors.elevatedSurfaceLight,
          fontWeight: FontWeight.w500,
          fontSize: getSp(AppDimensions.font16),
          fontFamily: AppFont.popinice,
        ),
        action: [
          Container(
            margin: EdgeInsetsGeometry.only(
              right: getWidth(AppDimensions.space10),
            ),
            height: getHeight(AppDimensions.containerWeight30),
            width: getWidth(AppDimensions.containerWeight30),
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(ImagePath.notification)),
            ),
            child: Align(
              alignment: AlignmentGeometry.topRight,
              child: Container(
                height: getWidth(AppDimensions.containerHeight20),
                width: getWidth(AppDimensions.containerWeight10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.red,
                ),
                child: Center(
                  child: CustomText(
                    text: "3",
                    fontSize: getSp(AppDimensions.font4),
                    color: AppColors.elevatedSurfaceLight,
                    fontFamily: AppFont.popinice,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(top: getHeight(AppDimensions.padding24)),
        child: Container(
          height: getHeight(double.infinity),
          width: getWidth(double.infinity),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(getRadius(AppDimensions.radius32)),
              topRight: Radius.circular(getRadius(AppDimensions.radius32)),
            ),
            color: AppColors.backgroundLight,
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.only(
              left: getWidth(AppDimensions.padding12),
              right: getWidth(AppDimensions.padding12),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: getHeight(AppDimensions.cardSwiperheight),
                  child: CardSwiper(
                    cardsCount: controller.myCards.length,

                    numberOfCardsDisplayed: controller.myCards.length >= 3
                        ? 3
                        : controller.myCards.length,
                    backCardOffset: const Offset(0, 40),
                    scale: 0.9,
                    cardBuilder: (context, index, x, y) =>
                        controller.myCards[index],
                  ),
                ),
                SizedBox(height: getHeight(AppDimensions.space64)),
                Padding(
                  padding: EdgeInsets.only(
                    left: getWidth(AppDimensions.padding12),
                    right: getWidth(AppDimensions.padding12),
                  ),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.homeItem.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 15,
                          crossAxisSpacing: 12,
                        ),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          controller.itemSelected.value == index;
                          if (index == 0) {
                            print("Account Card");
                          }
                          if (index == 1) {
                            Get.toNamed(AppRoutes.transferScreens);
                          }
                        },
                        child: Container(
                          padding: EdgeInsetsGeometry.only(
                            left: getWidth(AppDimensions.padding14),
                            right: getWidth(AppDimensions.padding14),
                            top: getHeight(AppDimensions.padding16),
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              getRadius(AppDimensions.radius20),
                            ),
                            color: AppColors.elevatedSurfaceLight,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CustomSvgIcon(
                                assetName:
                                    controller.homeItem[index]["imagePath"],
                                height: getHeight(AppDimensions.imageHeight28),
                                width: getWidth(AppDimensions.imageWeight28),
                              ),
                              SizedBox(
                                height: getHeight(AppDimensions.space20),
                              ),
                              CustomText(
                                text: controller.homeItem[index]['title'],
                                textAlign: TextAlign.center,
                                color: AppColors.backgroundDark.withValues(
                                  alpha: 0.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
