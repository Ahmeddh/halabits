import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:get/get.dart';
import 'package:halabits/app/bootstrapper.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  Future<void> getBalance() async {
    final balanceObj = await Bootstrapper.wallet.getBalance();
    final res = "Total Balance: ${balanceObj.total.toString()}";
    //print(res);
    //setState(() {
    //balance = balanceObj.total.toString();
    //displayText = res;
    //});
  }

  Future<void> syncWallet() async {
    Bootstrapper.wallet.sync(Bootstrapper.blockchain);
  }

  Future<void> getNewAddress() async {
    final res = await Bootstrapper.wallet
        .getAddress(addressIndex: const AddressIndex());
    //  setState(() {
    //displayText = res.address;
    //address = res.address;
    //});
  }

  Future<void> sendTx(String addressStr, int amount) async {
    try {
      final txBuilder = TxBuilder();
      final address = await Address.create(address: addressStr);
      final script = await address.scriptPubKey();
      final txBuilderResult = await txBuilder
          .addRecipient(script, amount)
          .feeRate(1.0)
          .finish(Bootstrapper.wallet);
      final sbt = await Bootstrapper.wallet.sign(psbt: txBuilderResult.psbt);
      final tx = await sbt.extractTx();
      await Bootstrapper.blockchain.broadcast(tx);
      //setState(() {
      //displayText = "Successfully broadcast $amount Sats to $addressStr";
      //});
    } on Exception catch (e) {
      //setState(() {
      //displayText = "Error: ${e.toString()}";
      //});
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}
