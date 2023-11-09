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
    var mnemonicBox = await Hive.openBox("mnemonicBox");

    mnemonicBox.get("mnemonics");
    mnemonicBox.put("mnemonics", mnemonics);
  }

  @override
  void onClose() {
    super.onClose();
  }
}
