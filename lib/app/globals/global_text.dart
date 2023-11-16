import 'package:flutter/material.dart';

class GlobalText {
  static textForm(String text, Color textColor, Color borderColor) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          color: borderColor),
      child: Text(text,
          style: TextStyle(color: textColor, fontWeight: FontWeight.w900)),
    );
  }
}
