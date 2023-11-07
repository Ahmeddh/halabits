import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/entry_controller.dart';

class EntryView extends GetView<EntryController> {
  const EntryView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EntryView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'EntryView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
