// ignore_for_file: non_constant_identifier_names

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ldk_node/ldk_node.dart' as ldk;

class Bootstrapper {
  static late ldk.Node ldkNode;
  static ldk.PublicKey? publicKey;
  static ldk.NetAddress? netAddress;
  static ldk.Bolt11Invoice? invoice;
  static ldk.ChannelId? channelId;

  static void initialize() async {
    final directory = await getApplicationDocumentsDirectory();
    Hive.init(directory.path);
  }
}
