import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:halabits/app/globals/global_button_style.dart';
import 'package:halabits/app/globals/global_elevated_button.dart';
import 'package:halabits/app/globals/global_text_style.dart';

import '../controllers/entry_controller.dart';

class EntryView extends GetView<EntryController> {
  const EntryView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('EntryView'),
          centerTitle: true,
        ),
        body: Obx(() => Column(
              children: [
                Center(
                    child: GlobalElevatedButton.elevatedButton(
                  "Generate Nmenomic",
                  GlobalButtonStyle.buttonStyle(Colors.white, Colors.black),
                  onMnemonicPressed,
                  Colors.white,
                  GlobalTextStyle.textStyle(Colors.white, 13, FontWeight.bold),
                )),
                Wrap(
                    spacing: 5,
                    children: controller.mnemonics
                        .map((mnemonic) => Chip(label: Text(mnemonic)))
                        .toList())
              ],
            )));
  }

  void onMnemonicPressed() async {
    controller.checkDatabase();
    /*  final response = await Mnemonic.create(WordCount.Words12);
    controller.mnemonic.value = response.asString();
    controller.mnemonics.value = controller.mnemonic.value.split(" ");*/
  }
}
