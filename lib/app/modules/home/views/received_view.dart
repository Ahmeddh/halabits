import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:halabits/app/modules/home/controllers/home_controller.dart';

class ReceivedView extends GetView<HomeController> {
  const ReceivedView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Obx(() => ListView(
              padding: const EdgeInsets.all(8),
              children: controller.transactions
                  .map((tx) => Text(tx.reactive.value?.received))
                  .toList(),
            )));
  }
}
