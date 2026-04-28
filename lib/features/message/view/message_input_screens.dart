import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';

class MessageInputScreens extends StatelessWidget {
  const MessageInputScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leading: Padding(
          padding: EdgeInsetsGeometry.only(
            left: getWidth(AppDimensions.padding24),
          ),
          child: Icon(
            Icons.arrow_back_ios,
            size: getHeight(AppDimensions.icon24),
            color: AppColors.backgroundDark,
          ),
        ),
        title: CustomText(
          text: AppStrings.bankAmerica.tr,
          fontSize: getSp(AppDimensions.font20),
          color: AppColors.backgroundDark,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.popinice,
        ),
      ),
    );
  }
}
