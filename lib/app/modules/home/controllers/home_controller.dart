import 'package:get/get.dart';
import 'package:halabits/app/bootstrapper.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final totalBalance = "0".obs;
  final address = "".obs;
  final displayMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    syncWallet();
    address.value = "";
    //"${Bootstrapper.address.substring(0, 8)} ... ${Bootstrapper.address.substring(34)}";
    super.onReady();
  }

  void getBalance() async {
    /*final balanceObj = await Bootstrapper.wallet.getBalance();
    totalBalance.value = balanceObj.total.toString();

    final transactions = await Bootstrapper.wallet.listTransactions(false);

    transactions.forEach((tx) {
      print(tx.reactive.value?.received);
    });*/
  }

  void syncWallet() async {
    /*await Bootstrapper.wallet.sync(Bootstrapper.blockchain);
    getBalance();*/
  }

  void getNewAddress() async {
    /*final res = await Bootstrapper.wallet
        .getAddress(addressIndex: const AddressIndex());
    address.value = res.address;*/
    //  setState(() {
    //displayText = res.address;
    //address = res.address;
    //});
  }

  @override
  void onClose() {
    super.onClose();
  }
}
