import 'package:ldk_node/ldk_node.dart' as ldk;
import 'package:bip39/bip39.dart' as bip39;
import 'package:path_provider/path_provider.dart';

class Bootstrapper {
  static void initialize() {
    const LDK_NODE_DIR = "LDK_NODE";
    const esploraURL = "https://mempool.space/testnet/api";
    const network = ldk.Network.Testnet;
  }
}
