import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';

class SettingsController {
  settingList(String text, IconData icon) {
    return ListTile(
      title: CustomText(
        text: text,
        fontSize: getSp(AppDimensions.font12),
        color: AppColors.backgroundDark,
        fontWeight: FontWeight.w400,
        fontFamily: AppFont.popinice,
      ),
      trailing: Icon(
        icon,
        color: AppColors.backgroundDark.withValues(alpha: 0.5),
        size: getHeight(AppDimensions.icon24),
      ),
    );
  }

  List<Map> settingItem = [
    {
      "title": AppStrings.password.tr,
      "action": Icons.arrow_forward_ios_outlined,
    },
    {
      "title": AppStrings.touchIDs.tr,
      "action": Icons.arrow_forward_ios_outlined,
    },
    {
      "title": AppStrings.languages.tr,
      "action": Icons.arrow_forward_ios_outlined,
    },
    {
      "title": AppStrings.appInformation.tr,
      "action": Icons.arrow_forward_ios_outlined,
    },
    {
      "title": AppStrings.customerCare.tr,
      "action": "19008989",
    },
  ];
}
