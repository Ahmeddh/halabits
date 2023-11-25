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
              children: controller.received
                  .map((tx) => Card(
                          child: ListTile(
                        title: Text(
                            "TxId : ${tx.id.toString().substring(0, 8)} ... ${tx.id.toString().substring(54)}",
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        subtitle: Text(
                            "Fee : ${tx.fee.toString()} | Amount : ${tx.received.toString()} SATS"),
                      )))
                  .toList(),
            )));
  }
}
