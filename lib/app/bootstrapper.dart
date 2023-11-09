import 'dart:io';

import 'package:bdk_flutter/bdk_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class Bootstrapper {
  static void initialize() async {
    //late Wallet wallet;
    //late Blockchain blockchain;
    //final getIt = GetIt.instance;

    //getIt.registerSingleton(Wallet);
    //getIt.registerSingleton(Blockchain);

    final directory = await getApplicationDocumentsDirectory();
    Hive.init(directory.path);
  }
}
