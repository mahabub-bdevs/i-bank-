import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_bank/features/home/view/home_screens.dart';
import 'package:i_bank/features/message/view/message_screens.dart';
import 'package:i_bank/features/search/view/search_screens.dart';
import 'package:i_bank/features/settings/view/settings_screens.dart';

class MainController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  final List<Widget> screens = [
    const HomeScreens(),
    const SearchScreens(),
    const MessageScreens(),
    const SettingsScreens(),
  ];
}
