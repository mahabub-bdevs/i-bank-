import 'package:flutter/material.dart';
import 'package:i_bank/core/core.dart';
import 'package:pinput/pinput.dart';

class PinputScreens extends StatelessWidget {
  const PinputScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final defolethame = PinTheme();
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
      //     Pinput(
      //       defaultPinTheme: PinTheme(
      //         width: 45,
      //         decoration: BoxDecoration(
      //        //   color: AppColors.primaryLight,
      // border: BoxBorder.all(
      //   color: AppColors.red
      // ),
      //           borderRadius: BorderRadius.circular(8),
      //         ),
      //       ),
      //       length: 6,
      //     ),



        ],
      ),
    );
  }
}
