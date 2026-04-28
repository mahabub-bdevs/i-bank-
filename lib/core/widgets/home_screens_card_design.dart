import 'package:flutter/material.dart';
import 'package:i_bank/core/core.dart';

class HomeScreensCardDesign extends StatelessWidget {
  final String imagePath;
  final String title;
  const HomeScreensCardDesign({
    super.key,
    required this.imagePath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getHeight(AppDimensions.containerHeight100),
      width: getWidth(AppDimensions.containerWeight100),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.radius16)),
        color: AppColors.elevatedSurfaceLight,
      ),
      child: SizedBox(
        width: getWidth(double.infinity),
        height: getHeight(double.infinity),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomSvgIcon(
              assetName: imagePath,
              height: getHeight(AppDimensions.imageHeight28),
              width: getWidth(AppDimensions.imageWeight28),
            ),
            SizedBox(height: getHeight(AppDimensions.space12)),
            CustomText(
              textAlign: TextAlign.center,
              text: title,
              fontFamily: AppFont.popinice,
              fontSize: getSp(AppDimensions.font12),
              fontWeight: FontWeight.w500,
              color: AppColors.backgroundDark.withValues(alpha: 0.4),
            ),
          ],
        ),
      ),
    );
  }
}
