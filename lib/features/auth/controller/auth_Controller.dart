import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final textInputController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final pinController = TextEditingController();

  final RxBool isButton = RxBool(false);
  final RxBool isPassWordButton = RxBool(false);
  final RxBool isPinButton = RxBool(false);
  final RxBool isPassword = RxBool(false);
  final RxBool isNewPassword = RxBool(false);
  final RxBool isCheck = RxBool(false);
  final RxBool isCheckBox = RxBool(false);
  @override
  void onInit() {
    super.onInit();
    textInputController.addListener(checkFields);
    passwordController.addListener(checkFields);
    phoneController.addListener(checkPassWordFields);
    pinController.addListener(checkPinFields);
  }

  void checkFields() {
    isButton.value =
        textInputController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty;
  }

  void checkPassWordFields() {
    isPassWordButton.value = phoneController.text.trim().isNotEmpty;
  }

  void checkPinFields() {
    isPinButton.value = pinController.text.trim().isNotEmpty;
  }

  @override
  void onClose() {
    textInputController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    pinController.dispose();
    super.onClose();
  }
}
