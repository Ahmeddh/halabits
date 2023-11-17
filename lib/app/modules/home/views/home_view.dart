import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:halabits/app/globals/global_card.dart';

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
}
