import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:number_to_words_english/number_to_words_english.dart'
    as english_words;

class ControllerSearch extends GetxController {
  final searchController = TextEditingController();
  final amountController = TextEditingController();
  final amountToController = TextEditingController();

  //Transfer Screens Controller



  final RxBool istextButtonButton = RxBool(false);
  RxInt selectedIndex = 2.obs;


  void onInit() {
    super.onInit();

    amountController.addListener(checkTextButtonFields);
    amountToController.addListener(checkTextButtonFields);
  }

  void checkTextButtonFields() {
    istextButtonButton.value = amountController.text.trim().isNotEmpty;
    istextButtonButton.value = amountToController.text.trim().isNotEmpty;
  }

  List<Map> searchItem = [
    {
      "title": AppStrings.branch.tr,
      "subtitle": AppStrings.searchForBranch.tr,
      "imagePath": ImagePath.brance,
    },
    {
      "title": AppStrings.interestRate.tr,
      "subtitle": AppStrings.searchForInterestRate.tr,
      "imagePath": ImagePath.inntrestRate,
    },
    {
      "title": AppStrings.exchangeRate.tr,
      "subtitle": AppStrings.searchForExchangeRate.tr,
      "imagePath": ImagePath.exchangeRate,
    },
    {
      "title": AppStrings.exchange.tr,
      "subtitle": AppStrings.exchangeAmountOfMoney.tr,
      "imagePath": ImagePath.exchange,
    },
  ];

  List<Map> branchList = [
    {
      "icon": Icons.location_on,

      "title": "Bank 1656 Union Street",
      "action": "50 m",
    },
    {"icon": Icons.location_on, "title": "Bank Secaucus", "action": "1,2 km"},
    {
      "icon": Icons.location_on,

      "title": "Bank 1657 Riverside Drive",
      "action": "5,3 km",
    },
    {"icon": Icons.location_on, "title": "Bank Rutherford", "action": "70m"},
    {
      "icon": Icons.location_on,

      "title": "Bank 1656 Union Street",
      "action": "30m",
    },
  ];

  List<Map> interestRateList = [
    {"title": "Individual customers", "min": "1m", "action": "4.50%"},
    {"title": "Corporate customers", "min": "2m", "action": "5.50%"},
    {"title": "Individual customers", "min": "1m", "action": "4.50%"},
    {"title": "Corporate customers", "min": "6m", "action": "2.50%"},
    {"title": "Individual customers", "min": "1m", "action": "4.50%"},
    {"title": "Individual customers", "min": "1m", "action": "4.50%"},
    {"title": "Corporate customers", "min": "7m", "action": "6.80%"},
    {"title": "Individual customers", "min": "1m", "action": "4.50%"},
    {"title": "Individual customers", "min": "1m", "action": "4.50%"},
    {"title": "Individual customers", "min": "1m", "action": "4.50%"},
    {"title": "Individual customers", "min": "12m", "action": "5.90%"},
    {"title": "Individual customers", "min": "1m", "action": "4.50%"},
  ];

  List<Map> exchangeRateList = [
    {
      "imagePath": ImagePath.vn,
      "title": "Vietnam",
      "buy": "1.403",
      "sell": "1.746",
    },
    {
      "imagePath": ImagePath.ni,
      "title": "Nicaragua",
      "buy": "9.123",
      "sell": "12.09",
    },
    {
      "imagePath": ImagePath.kr,
      "title": "Korea",
      "buy": "3.704",
      "sell": "5.151",
    },
    {
      "imagePath": ImagePath.ru,
      "title": "Russia",
      "buy": "116.0",
      "sell": "144.4",
    },
    {
      "imagePath": ImagePath.cn,
      "title": "China",
      "buy": "1.725",
      "sell": "2.234",
    },
    {
      "imagePath": ImagePath.pt,
      "title": "Portuguese",
      "buy": "1.403",
      "sell": "1.746",
    },
    {
      "imagePath": ImagePath.kr,
      "title": "Korea",
      "buy": "3.454",
      "sell": "4.312",
    },
    {
      "imagePath": ImagePath.fr,
      "title": "French",
      "buy": "23.45",
      "sell": "34.56",
    },
    {
      "imagePath": ImagePath.ni,
      "title": "Nicaragua",
      "buy": "263.1",
      "sell": "300.3",
    },
    {
      "imagePath": ImagePath.cn,
      "title": "China",
      "buy": "1.725",
      "sell": "2.234",
    },
  ];

  List<Map> languageList = [
    {"ImagePath": ImagePath.vn, "title": AppStrings.vietnamese.tr},
    {"ImagePath": ImagePath.fr, "title": AppStrings.french.tr},
    {"ImagePath": ImagePath.en, "title": AppStrings.english.tr},
    {"ImagePath": ImagePath.jp, "title": AppStrings.japanese.tr},
    {"ImagePath": ImagePath.pt, "title": AppStrings.portuguese.tr},
    {"ImagePath": ImagePath.cn, "title": AppStrings.china.tr},
    {"ImagePath": ImagePath.kr, "title": AppStrings.korea.tr},
    {"ImagePath": ImagePath.ni, "title": AppStrings.nicaragua.tr},
    {"ImagePath": ImagePath.ru, "title": AppStrings.russia.tr},
    {"ImagePath": ImagePath.pt, "title": AppStrings.portuguese.tr},
    {"ImagePath": ImagePath.fr, "title": AppStrings.french.tr},
  ];




}
