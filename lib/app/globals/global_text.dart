import 'package:flutter/material.dart';

class GlobalText {
  static text(String text, Color textColor, Color backgroundColor) {
    return Container(
      alignment: Alignment.center,
      height: 50,
      width: 200,
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.grey.shade600, spreadRadius: 1, blurRadius: 15)
          ],
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          color: backgroundColor),
      child: Text(text,
          style: TextStyle(color: textColor, fontWeight: FontWeight.w900)),
    );
  }
}
