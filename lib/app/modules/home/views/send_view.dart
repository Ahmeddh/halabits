import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:halabits/app/globals/global_button_style.dart';
import 'package:halabits/app/globals/global_elevated_button.dart';
import 'package:halabits/app/globals/global_text_form.dart';
import 'package:halabits/app/globals/global_text_style.dart';

import '../controllers/home_controller.dart';

class SendView extends GetView<HomeController> {
  const SendView({Key? key}) : super(key: key);

  static final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: SingleChildScrollView(
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.center,
          children: [
            sendForm(context),
          ],
        ),
      ),
    ));
  }

  Widget sendForm(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(10),
        child: Obx(() => !controller.isSending.value
            ? Form(
                key: _formKey,
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                        padding: const EdgeInsets.all(5),
                        child: GlobalTextForm.textForm(
                            "Receiver's Address",
                            "Receiver's address cannot be empty",
                            TextInputType.text,
                            onAddressChanged,
                            false)),
                    Padding(
                        padding: const EdgeInsets.all(5),
                        child: GlobalTextForm.textForm(
                            "Amount",
                            "Amount cannot be empty",
                            TextInputType.number,
                            onAmountChanged,
                            false)),
                    const SizedBox(
                      height: 5,
                    ),
                    const SizedBox(height: 5),
                    Row(children: [
                      Expanded(
                          child: Padding(
                              padding: const EdgeInsets.all(5),
                              child:
                                  SizedBox(height: 50, child: sendButton()))),
                    ])
                  ],
                ),
              )
            : const Center(child: CircularProgressIndicator())));
  }

  void onEmptyTap() {}

  Widget sendButton() {
    return GlobalElevatedButton.elevatedButton(
        "Send",
        GlobalButtonStyle.buttonStyle(Colors.white, Colors.black),
        onSendPressed,
        Colors.white,
        GlobalTextStyle.textStyle(Colors.white, 13, FontWeight.bold));
  }

  void onSendPressed() {
    /*_formKey.currentState?.saveAndValidate();
    debugPrint(_formKey.currentState?.value.toString());
    _formKey.currentState?.validate();
    debugPrint(_formKey.currentState?.instantValue.toString());*/

    final FormState? form = _formKey.currentState;
    if (!form!.validate()) {
    } else {
      Get.find<HomeController>().sendTx();
    }
  }

  void onAmountChanged(String text) {
    controller.amount.value = int.parse(text);
  }

  void onAddressChanged(String text) {
    controller.receiverAddress.value = text;
    //print(controller.receiverAddress.value);
  }
}
