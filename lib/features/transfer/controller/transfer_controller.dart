import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/core/utils/app_images.dart';
import 'package:i_bank/core/utils/app_strings.dart';
import 'package:number_to_words_english/number_to_words_english.dart'
    as english_words;

class TransferController extends GetxController {
  final nameController = TextEditingController();
  final cardController = TextEditingController();
  final amountSController = TextEditingController();
  final contentController = TextEditingController();
  final chooseAccountController = TextEditingController();

  final fromController = TextEditingController();
  final toController = TextEditingController();
  final cardSController = TextEditingController();
  final transactionController = TextEditingController();
  final contentSController = TextEditingController();
  final amountController = TextEditingController();
  final otpController = TextEditingController();

  //Transfer to another bank
  final chooseBankController = TextEditingController();
  final chooseBranchController = TextEditingController();
  final nameAnotherController = TextEditingController();
  final cardNumberAnotherController = TextEditingController();
  final amountAnotherController = TextEditingController();
  final noteAnotherController = TextEditingController();
  var amountInAnotherWords = "".obs;

  final RxBool isCheckBox = RxBool(false);
  var amountInWords = "".obs;
  final RxInt personSelect = RxInt(-1);
  RxInt selectedCard = RxInt(-1);
  RxBool isTextSelect = RxBool(false);
  RxBool isOtpSelect = RxBool(false);
  RxBool isFingarprint = RxBool(false);

  void convertAmount(String input) {
    if (input.isNotEmpty) {
      try {
        int? amount = int.tryParse(input);

        if (amount != null) {
          amountInWords.value = english_words.NumberToWordsEnglish.convert(
            amount,
          );
        } else {
          amountInWords.value = "";
        }
      } catch (e) {
        amountInWords.value = "";
      }
    } else {
      amountInWords.value = "";
    }
  }

  void convertAnotherAmount(String input) {
    if (input.isNotEmpty) {
      try {
        int? amount = int.tryParse(input);

        if (amount != null) {
          amountInAnotherWords.value =
              english_words.NumberToWordsEnglish.convert(amount);
        } else {
          amountInAnotherWords.value = "";
        }
      } catch (e) {
        amountInAnotherWords.value = "";
      }
    } else {
      amountInAnotherWords.value = "";
    }
  }

  List<Map> transferItemList = [
    {"imagePath": ImagePath.creditCardW, "text": AppStrings.transferViaCard.tr},
    {
      "imagePath": ImagePath.persionIcon,
      "text": AppStrings.transferToSameBank.tr,
    },
    {
      "imagePath": ImagePath.homeIcon,
      "text": AppStrings.transferToAnotherBank.tr,
    },
  ];

  List<Map> personCard = [
    {"imagePath": ImagePath.addIcon, "name": ""},
    {"imagePath": ImagePath.emmaPicture, "name": "Emma"},
    {"imagePath": ImagePath.justinPicture, "name": "Justin"},
    {"imagePath": ImagePath.emmaPicture, "name": "Emma"},
    {"imagePath": ImagePath.justinPicture, "name": "Justin"},
    {"imagePath": ImagePath.emmaPicture, "name": "Emma"},
    {"imagePath": ImagePath.justinPicture, "name": "Justin"},
    {"imagePath": ImagePath.emmaPicture, "name": "Emma"},
    {"imagePath": ImagePath.justinPicture, "name": "Justin"},
    {"imagePath": ImagePath.emmaPicture, "name": "Emma"},
    {"imagePath": ImagePath.justinPicture, "name": "Justin"},
  ];

  void onInit() {
    super.onInit();

    fromController.addListener(checkTextButtonFields);
    toController.addListener(checkTextButtonFields);
    cardSController.addListener(checkTextButtonFields);
    transactionController.addListener(checkTextButtonFields);
    contentSController.addListener(checkTextButtonFields);
    amountSController.addListener(checkTextButtonFields);
    otpController.addListener(checkOtpFields);
  }

  void checkTextButtonFields() {
    isTextSelect.value = amountController.text.trim().isNotEmpty;
    isTextSelect.value = toController.text.trim().isNotEmpty;
    isTextSelect.value = cardSController.text.trim().isNotEmpty;
    isTextSelect.value = contentSController.text.trim().isNotEmpty;
    isTextSelect.value = transactionController.text.trim().isNotEmpty;
    isTextSelect.value = fromController.text.trim().isNotEmpty;
  }

  void checkOtpFields() {
    isOtpSelect.value = otpController.text.trim().isNotEmpty;
  }

  List<String> bankList = [
    "Fifth Third",
    "Bank of the West",
    "Wells Fargo",
    "JP Morgan Chae",
    "US bank",
    "HSBS bank",
    "Citybank",
    "Ame Express",
  ];

  void onBankSelect(String name) {
    chooseBankController.text = name;
    Get.back();
  }
}
