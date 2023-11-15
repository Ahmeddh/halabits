import 'dart:io';

import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:get/get.dart';
import 'package:halabits/app/bootstrapper.dart';
import 'package:hive/hive.dart';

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
    //print(mnemonicsList);

    if (mnemonicsList == null) {
      final response = await Mnemonic.create(WordCount.Words12);
      mnemonic.value = response.asString();
      mnemonics.value = mnemonic.value.split(" ").toList();
      mnemonicBox.put("mnemonic", response.asString());
      mnemonicBox.put("mnemonics", mnemonics);

      //blockchainInit();
      generateOrLoadWallet();
    } else {
      // mnemonicBox.delete("mnenomic");
      //mnemonicBox.delete("mnemonics");
      mnemonic.value = mnemonicValue;
      mnemonics.value = mnemonicsList;

      //blockchainInit();
      generateOrLoadWallet();
    }
  }

  Future<List<Descriptor>> getDescriptors(String mnemonic) async {
    final descriptors = <Descriptor>[];
    try {
      for (var e in [KeychainKind.External, KeychainKind.Internal]) {
        final mnemonicObj = await Mnemonic.fromString(mnemonic);
        final descriptorSecretKey = await DescriptorSecretKey.create(
          network: Network.Testnet,
          mnemonic: mnemonicObj,
        );
        final descriptor = await Descriptor.newBip84(
          secretKey: descriptorSecretKey,
          network: Network.Testnet,
          keychain: e,
        );
        descriptors.add(descriptor);
      }
      return descriptors;
    } on Exception catch (e) {
      rethrow;
    }
  }

  Future<void> blockchainInit() async {
    Bootstrapper.blockchain = await Blockchain.create(
        config: const BlockchainConfig.electrum(
            config: ElectrumConfig(
                stopGap: 10,
                timeout: 5,
                retry: 5,
                url: "ssl://electrum.blockstream.info:60002",
                validateDomain: false)));
  }

  void generateOrLoadWallet() async {
    //var mnemonicObject = await Mnemonic.fromString(mnemonic.value);

    final descriptors = await getDescriptors(mnemonic.value);
    await blockchainInit();

    final res = await Wallet.create(
        descriptor: descriptors[0],
        changeDescriptor: descriptors[1],
        network: Network.Testnet,
        databaseConfig: const DatabaseConfig.memory());
    var addressInfo = await res.getAddress(addressIndex: const AddressIndex());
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
