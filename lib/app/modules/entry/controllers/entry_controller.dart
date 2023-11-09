import 'dart:io';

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
    await Hive.openBox("myBox");

    var box = Hive.box('myBox');

    box.put('name', 'David');

    var name = box.get('name');

    print('Name: $name');

    //print(Directory.current.path);
    //var mnemonicBox = await Hive.openBox("mnemonicBox");

    //var results = mnemonicBox.get("mnemonics");
    //print(results);
    //mnemonicBox.put("mnemonics", mnemonics);
  }

  @override
  void onClose() {
    super.onClose();
  }
}
