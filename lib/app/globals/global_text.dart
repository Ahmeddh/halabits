import 'package:flutter/material.dart';

class GlobalText {
  static text(String text, Color textColor, Color backgroundColor) {
    return Container(
      height: 50,
      width: 200,
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          color: backgroundColor),
      child: Text(text,
          style: TextStyle(color: textColor, fontWeight: FontWeight.w900)),
    );
  }
}
