import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:flutter/material.dart';
import 'package:i_bank/features/auth/view/change_password_screens.dart';
import 'package:i_bank/features/auth/view/change_password_two_screens.dart';
import 'package:i_bank/features/auth/view/forgot_password_screens.dart';
import 'package:i_bank/features/auth/view/forgot_password_two_screens.dart';
import 'package:i_bank/features/auth/view/login_screens.dart';
import 'package:i_bank/features/auth/view/sing_up_One_screens.dart';
import 'package:i_bank/features/home/view/home_screens.dart';
import 'package:i_bank/features/main/view/main_screens.dart';
import 'package:i_bank/features/message/view/message_input_screens.dart';
import 'package:i_bank/features/message/view/message_screens.dart';
import 'package:i_bank/features/pinput_screens.dart';
import 'package:i_bank/features/search/view/exchange%20_ate_screens.dart';
import 'package:i_bank/features/search/view/exchange_screens.dart';
import 'package:i_bank/features/search/view/interest_rate_screens.dart';
import 'package:i_bank/features/search/view/language_screens.dart';
import 'package:i_bank/features/search/view/search_for_brance_screens.dart';
import 'package:i_bank/features/search/view/search_screens.dart';
import 'package:i_bank/features/settings/view/settings_screens.dart';
import 'package:i_bank/features/transfer/view/transfer-another_confirm_screens.dart';
import 'package:i_bank/features/transfer/view/transfer_confirm_screens.dart';
import 'package:i_bank/features/transfer/view/transfer_screens.dart';
import 'package:i_bank/features/transfer/view/transfer_successfully_screens.dart';

import 'app_routes.dart';

class AppPages {
  // Bindings are now handled globally in AppBinding (fenix: true)
  static final routes = [
    GetPage(name: AppRoutes.login, page: () => const LoginScreens()),
    GetPage(
      name: AppRoutes.singUpOneScreens,
      page: () => const SingUpOneScreens(),
    ),
    GetPage(
      name: AppRoutes.forgotPasswordScreens,
      page: () => const ForgotPasswordScreens(),
    ),
    GetPage(
      name: AppRoutes.forgotPasswordTwoScreens,
      page: () => const ForgotPasswordTwoScreens(),
    ),
    GetPage(
      name: AppRoutes.changePasswordScreens,
      page: () => const ChangePasswordScreens(),
    ),
    GetPage(
      name: AppRoutes.changePasswordTwoScreens,
      page: () => const ChangePasswordTwoScreens(),
    ),
    GetPage(name: AppRoutes.mainScreens, page: () => const MainScreens()),
    GetPage(name: AppRoutes.homeScreens, page: () => const HomeScreens()),
    GetPage(
      name: AppRoutes.settingsScreens,
      page: () => const SettingsScreens(),
    ),
    GetPage(name: AppRoutes.searchScreens, page: () => const SearchScreens()),
    GetPage(
      name: AppRoutes.searchForBranchScreens,
      page: () => const SearchForBranceScreens(),
    ),
    GetPage(
      name: AppRoutes.interestRateScreens,
      page: () => const InterestRateScreens(),
    ),
    GetPage(
      name: AppRoutes.exchangeAteScreens,
      page: () => const ExchangeAteScreens(),
    ),
    GetPage(
      name: AppRoutes.languageScreens,
      page: () => const LanguageScreens(),
    ),
    GetPage(
      name: AppRoutes.exchangeScreens,
      page: () => const ExchangeScreens(),
    ),
    GetPage(
      name: AppRoutes.transferScreens,
      page: () => const TransferScreens(),
    ),
    GetPage(
      name: AppRoutes.transferConfirmScreens,
      page: () => const TransferConfirmScreens(),
    ),
    GetPage(
      name: AppRoutes.transferSuccessfullyScreens,
      page: () => const TransferSuccessfullyScreens(),
    ),
    GetPage(
      name: AppRoutes.transferAnotherConfirmScreens,
      page: () => const TransferAnotherConfirmScreens(),
    ),
    GetPage(name: AppRoutes.messageScreens, page: () => const MessageScreens()),
    GetPage(
      name: AppRoutes.messageInputScreens,
      page: () => const MessageInputScreens(),
    ),

    GetPage(name: AppRoutes.pinputScreens, page: () => const PinputScreens()),
  ];
}
