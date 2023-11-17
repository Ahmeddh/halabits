import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:halabits/app/globals/global_button_style.dart';
import 'package:halabits/app/globals/global_card.dart';
import 'package:halabits/app/globals/global_elevated_button.dart';
import 'package:halabits/app/globals/global_text_style.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    return Scaffold(
        appBar: AppBar(
          title: const Text('HomeView'),
          centerTitle: true,
        ),
        body: Obx(
          () => Center(
              child: CryptoCard.card(controller.address.value,
                  controller.totalBalance.value, Colors.white, Colors.black)),
        ));
  }

  void onSentTransactionsPressed() {}

  Widget sentTransactionsButton() {
    return GlobalElevatedButton.elevatedButton(
        "Sent Transactions",
        GlobalButtonStyle.buttonStyle(Colors.white, Colors.blue),
        onSentTransactionsPressed,
        Colors.white,
        GlobalTextStyle.textStyle(Colors.white, 13, FontWeight.bold));
  }

  void onReceivedTransactionsPressed() {}

  Widget receivedTransactionsButton() {
    return GlobalElevatedButton.elevatedButton(
        "Received Transactions",
        GlobalButtonStyle.buttonStyle(Colors.white, Colors.black),
        onReceivedTransactionsPressed,
        Colors.white,
        GlobalTextStyle.textStyle(Colors.white, 13, FontWeight.bold));
  }
}
