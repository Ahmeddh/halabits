import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:get/get.dart';
import 'package:halabits/app/bootstrapper.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final totalBalance = "0".obs;
  final address = "".obs;
  final displayMessage = "".obs;
  final transactions = [].obs;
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

    transactions.value = await Bootstrapper.wallet.listTransactions(false);

    trans.forEach((tx) {
      print(tx.reactive.value?.received);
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
