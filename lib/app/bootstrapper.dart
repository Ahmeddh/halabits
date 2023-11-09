import 'dart:io';

import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

class Bootstrapper {
  static void initialize() {
    //late Wallet wallet;
    //late Blockchain blockchain;
    //final getIt = GetIt.instance;

    //getIt.registerSingleton(Wallet);
    //getIt.registerSingleton(Blockchain);

    var path = Directory.current.path;
    Hive.init(path);
  }
}
