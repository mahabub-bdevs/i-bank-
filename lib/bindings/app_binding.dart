
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:i_bank/features/auth/controller/auth_Controller.dart';
import 'package:i_bank/features/home/controller/homeController.dart';
import 'package:i_bank/features/main/controller/controller.dart';
import 'package:i_bank/features/message/contoller/message_controller.dart';
import 'package:i_bank/features/search/controller/search_controller.dart';
import 'package:i_bank/features/settings/controller/settings_controller.dart';
import 'package:i_bank/features/transfer/controller/transfer_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {



    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
    Get.lazyPut<MainController>(() => MainController(), fenix: true);
    Get.lazyPut<Homecontroller>(() => Homecontroller(), fenix: true);
    Get.lazyPut<ControllerSearch>(() => ControllerSearch(), fenix: true);
    Get.lazyPut<TransferController>(() => TransferController(), fenix: true);
    Get.lazyPut<MessageController>(() => MessageController(), fenix: true);
    Get.lazyPut<SettingsController>(() => SettingsController(), fenix: true);




    // ─── Core Global Singletons ───────────────────────────────────────────────
    // StorageService is initialized in main.dart before runApp.
    // We skip re-registering it here to avoid duplicate registration.
    // Get.put<NetworkCaller>(NetworkCaller(), permanent: true);
    //
    // // ─── Repositories (Permanent Singletons) ─────────────────────────────────
    // // Repositories are stateless adapters — they never need to be recreated.
    // Get.put<AuthRepository>(AuthRepository(), permanent: true);
    // Get.put<HomeRepository>(HomeRepository(), permanent: true);
    //
    // // ─── Transient Controllers (fenix: true) ─────────────────────────────────
    // // These screens are navigated away from and back to, so fenix allows
    // // GetX to recreate them when needed without keeping them in memory.
    // Get.lazyPut<SplashController>(() => SplashController(), fenix: true);
    // Get.lazyPut<OnboardingController>(() => OnboardingController(), fenix: true);
    // Get.lazyPut<LoginController>(() => LoginController(), fenix: true);
    //
    // // ─── Persistent Controllers (no fenix) ───────────────────────────────────
    // // These are long-lived and should NOT be rebuilt on re-navigation.
    // // Using fenix on these would mask memory management issues.
    // Get.lazyPut<MainController>(() => MainController(), fenix: true);
    // Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    // Get.lazyPut<StressController>(() => StressController(), fenix: true);
  }
}
