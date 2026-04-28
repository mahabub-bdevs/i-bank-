import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart';
import 'package:i_bank/core/core.dart';

class TransferSuccessfullyScreens extends StatelessWidget {
  const TransferSuccessfullyScreens({super.key});

  @override
  Widget build(BuildContext context) {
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
          text: AppStrings.confirm.tr,
          fontSize: getSp(AppDimensions.font20),
          color: AppColors.backgroundDark,
          fontFamily: AppFont.popinice,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SizedBox(
        width: getWidth(double.infinity),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomSvgIcon(
              assetName: ImagePath.confirmIllustration,
              height: getHeight(AppDimensions.imageHeight220),
              width: getWidth(AppDimensions.imageWeight345),
              boxFit: BoxFit.cover,
            ),
            SizedBox(height: getHeight(AppDimensions.space45)),
            CustomText(
              text: AppStrings.transferSuccessful.tr,
              fontSize: getSp(AppDimensions.font16),
              fontWeight: FontWeight.w600,
              fontFamily: AppFont.popinice,
              color: AppColors.primaryLight,
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: AppStrings.youHaveSuccessfully.tr,
                    style: GoogleFonts.poppins(
                      fontSize: getSp(AppDimensions.font16),
                      color: AppColors.backgroundDark,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: AppStrings.dolor.tr,
                    style: GoogleFonts.poppins(
                      fontSize: getSp(AppDimensions.font16),
                      color: AppColors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: AppStrings.to.tr,
                    style: GoogleFonts.poppins(
                      fontSize: getSp(AppDimensions.font16),
                      color: AppColors.backgroundDark,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: AppStrings.amanda.tr,
                    style: GoogleFonts.poppins(
                      fontSize: getSp(AppDimensions.font16),
                      color: AppColors.primaryLight,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space35)),
            Padding(
              padding: EdgeInsets.only(
                left: getWidth(AppDimensions.space24),
                right: getWidth(AppDimensions.space24),
              ),
              child: CustomButton(
                text: AppStrings.confirm.tr,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
