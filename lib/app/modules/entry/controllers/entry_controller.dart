import 'dart:io';

import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class EntryController extends GetxController {
  //TODO: Implement EntryController
  final mnemonic = "".obs;
  final mnemonics = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  void checkDatabase() async {
    //await Hive.openBox("myBox");

    //var box = Hive.box('myBox');
    //box.delete("myBox");
    //box.put('name', 'David');

    //var name = box.get('name');

    //print('Name: $name');

    //print(Directory.current.path);
    var mnemonicBox = await Hive.openBox("mnemonicBox");

    var results = mnemonicBox.get("mnemonics");
    if (results == null) {
      final response = await Mnemonic.create(WordCount.Words12);
      mnemonic.value = response.asString();
      mnemonics.value = mnemonic.value.split(" ").toList();
      //print(mnemonics);
      mnemonicBox.put("mnemonics", mnemonics);
    } else {
      mnemonics.value = results;
    }
    //print(results[0]);
  }

  @override
  void onClose() {
    super.onClose();
  }
}
