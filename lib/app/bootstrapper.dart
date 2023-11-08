import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:get_it/get_it.dart';

class Bootstrapper {
  static void initialize() {
    //late Wallet wallet;
    //late Blockchain blockchain;
    final getIt = GetIt.instance;

    getIt.registerSingleton(Wallet);
    getIt.registerSingleton(Blockchain);
  }
}
