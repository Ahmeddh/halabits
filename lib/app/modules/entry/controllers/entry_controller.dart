import 'dart:io';

import 'package:get/get.dart';
import 'package:halabits/app/bootstrapper.dart';
import 'package:halabits/app/modules/home/views/home_view.dart';
import 'package:hive/hive.dart';
import 'package:ldk_node/ldk_node.dart' as ldk;

class EntryController extends GetxController {
  //TODO: Implement EntryController
  final mnemonic = "".obs;
  final mnemonics = <String>[].obs;

  //late Wallet wallet;
  //late Blockchain blockchain;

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
    var mnemonicValue = mnemonicBox.get("mnemonic");
    var mnemonicsList = mnemonicBox.get("mnemonics");

    mnemonic.value = mnemonicValue;
    mnemonics.value = mnemonicsList;

    var myBuilder = ldk.Builder()
        .setEntropyBip39Mnemonic(mnemonic: ldk.Mnemonic(mnemonic.value))
        .setNetwork(Bootstrapper.network)
        .setEsploraServer(esploraServerUrl: Bootstrapper.esploraURL);

    Bootstrapper.ldkNode = await myBuilder.build();
    await Bootstrapper.ldkNode.start();

    var myAddress = await Bootstrapper.ldkNode.newOnchainAddress();
    Bootstrapper.address = myAddress.internal;
    Get.to(() => const HomeView());
  }

  @override
  void onClose() {
    super.onClose();
  }
}
