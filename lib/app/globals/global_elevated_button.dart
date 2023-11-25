import 'package:flutter/material.dart';

class GlobalElevatedButton {
  static elevatedButton(String label, ButtonStyle buttonStyle,
      Function pressedFunction, Color labelColor, TextStyle textStyle) {
    return ElevatedButton(
      onPressed: () {
        pressedFunction();
      },
      style:
          buttonStyle, //ElevatedButton.styleFrom(backgroundColor: Colors.red),
      child: Text(label, style: textStyle),
    );
  }
}
