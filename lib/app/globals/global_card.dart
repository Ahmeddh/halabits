import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:halabits/app/bootstrapper.dart';

class CryptoCard {
  static card(
      String address, String balance, Color textColor, Color backgroundColor) {
    return Container(
        margin: EdgeInsets.all(10.0),
        alignment: Alignment.center,
        height: 100,
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.shade600, spreadRadius: 1, blurRadius: 5)
            ],
            borderRadius: const BorderRadius.all(Radius.circular(10.0)),
            color: backgroundColor),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(address,
                  style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 25)),
              IconButton(
                  onPressed: () async {
                    await Clipboard.setData(
                        ClipboardData(text: Bootstrapper.address.toString()));
                    Get.snackbar(
                        "Halabits Wallet", "Address copied to clipboard");
                  },
                  icon: Icon(
                    Icons.copy,
                    color: Colors.white,
                  ))
            ]),
            Container(
              height: 30,
            ),
            Text("${balance} SATS",
                style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 15))
          ],
        ));
  }
}
