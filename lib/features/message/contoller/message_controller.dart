import 'package:get/get.dart';
import 'package:i_bank/core/core.dart';
import 'package:i_bank/core/utils/app_strings.dart';

class MessageController extends GetxController {
  List<Map> messageList = [
    {
      "leading": ImagePath.bankAmerica,
      "title": AppStrings.bankAmerica.tr,
      "subTitle": AppStrings.bankOfAmerica.tr,
      "action": "Today",
    },
    {
      "leading": ImagePath.accountPicture,
      "title": AppStrings.account.tr,
      "subTitle": AppStrings.yourAccountIsLimited.tr,
      "action": "12/10",
    },
    {
      "leading": ImagePath.alert,
      "title": AppStrings.alert.tr,
      "subTitle": AppStrings.yourStatementIsReady.tr,
      "action": "11/10",
    },
    {
      "leading": ImagePath.paypal,
      "title": AppStrings.paypal.tr,
      "subTitle": AppStrings.yourAccountHasBeen.tr,
      "action": "10/11",
    },
    {
      "leading": ImagePath.withdrow,
      "title": AppStrings.withdraw.tr,
      "subTitle": AppStrings.dearCustomer.tr,
      "action": "10/12",
    },

  ];
}
