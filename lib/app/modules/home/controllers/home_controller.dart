import 'dart:ffi';

import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:get/get.dart';
import 'package:halabits/app/bootstrapper.dart';
import 'package:halabits/app/modules/home/received_model.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final totalBalance = "0".obs;
  final address = "".obs;
  final displayMessage = "".obs;
  final received = <Received>[].obs;
  final receive = Received().obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    syncWallet();
    address.value =
        "${Bootstrapper.address.substring(0, 8)} ... ${Bootstrapper.address.substring(34)}";
    super.onReady();
  }

  void getBalance() async {
    final balanceObj = await Bootstrapper.wallet.getBalance();
    totalBalance.value = balanceObj.total.toString();

    final trans = await Bootstrapper.wallet.listTransactions(false);

    //final trans = await Bootstrapper.wallet.listTransactions(false);

    trans.forEach((tx) {
      var receiveData = Received();

      receiveData
        ..id = tx.reactive.value?.txid
        ..received = tx.reactive.value?.received.toString()
        ..fee = tx.reactive.value?.fee.toString();
      received.add(receiveData);
    });
  }

  void syncWallet() async {
    await Bootstrapper.wallet.sync(Bootstrapper.blockchain);
    getBalance();
  }

  void getNewAddress() async {
    final res = await Bootstrapper.wallet
        .getAddress(addressIndex: const AddressIndex());
    address.value = res.address;
    //  setState(() {
    //displayText = res.address;
    //address = res.address;
    //});
  }

  void sendTx(String addressStr, int amount) async {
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
      displayMessage.value =
          "Successfully broadcast $amount Sats to $addressStr";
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
