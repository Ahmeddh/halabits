import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:halabits/app/globals/global_button_style.dart';
import 'package:halabits/app/globals/global_card.dart';
import 'package:halabits/app/globals/global_elevated_button.dart';
import 'package:halabits/app/globals/global_text_form.dart';
import 'package:halabits/app/globals/global_text_style.dart';
import 'package:halabits/app/modules/home/views/received_view.dart';
import 'package:halabits/app/modules/home/views/send_view.dart';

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
      body: Obx(() => SingleChildScrollView(
              child: Column(children: [
            CryptoCard.card(controller.address.value,
                controller.totalBalance.value, Colors.white, Colors.black),
            const SizedBox(height: 5),
            tabSection(context),
          ]))),
    );
  }

  Widget tabSection(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const TabBar(labelColor: Colors.black, tabs: [
            Tab(
              text: "Transfer",
              icon: Icon(Icons.arrow_right_alt),
            ),
            Tab(
              text: "Sent",
              icon: Icon(Icons.arrow_upward),
            ),
            Tab(text: "Received", icon: Icon(Icons.arrow_downward)),
          ]),
          SizedBox(
            //Add this to give height
            height: MediaQuery.of(context).size.height * 0.50,
            child: TabBarView(children: [
              SendView(),
              const Text("Articles Body"),
              const ReceivedView(),
            ]),
          ),
        ],
      ),
    );
  }
}
