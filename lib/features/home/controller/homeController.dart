import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/core/widgets/custom_card_stack.dart';

class Homecontroller extends GetxController {
  final RxInt itemSelected = RxInt(-1);

  final List<Widget> myCards = [
    const BankCardWidget(
      holderName: "John Smith",
      balance: "\$3,469.52",
      cardNumber: "4756  ••••  ••••  9018",
      gradientColors: [Color(0xFF0D0B4A), Color(0xFF2D62ED)],
    ),
    const BankCardWidget(
      holderName: "Mahabub Alam",
      balance: "\$10,250.00",
      cardNumber: "5124  ••••  ••••  1234",
      gradientColors: [Color(0xFF4A0D0D), Color(0xFFEF4444)],
    ),
    BankCardWidget(
      holderName: "Majharul Islam",
      balance: "\$10,850.50",
      cardNumber: "5945  ••••  ••••  4321",
      gradientColors: [AppColors.buttoncolor, AppColors.box2color],
    ),
  ];

  final List<Map> homeItem = [
    {"imagePath": ImagePath.wallet, "title": AppStrings.accountCard.tr},
    {"imagePath": ImagePath.transfer, "title": AppStrings.transfer.tr},
    {"imagePath": ImagePath.withdraw, "title": AppStrings.withdraw.tr},
    {
      "imagePath": ImagePath.mobileBanking,
      "title": AppStrings.mobilePrepaid.tr,
    },
    {"imagePath": ImagePath.payBill, "title": AppStrings.payBill.tr},
    {"imagePath": ImagePath.saveOnline, "title": AppStrings.saveOnline.tr},
    {"imagePath": ImagePath.creditCard, "title": AppStrings.creditCard.tr},
    {
      "imagePath": ImagePath.fileParagraph,
      "title": AppStrings.transactionReport.tr,
    },
    {"imagePath": ImagePath.contact, "title": AppStrings.beneficiary.tr},
  ];
}
