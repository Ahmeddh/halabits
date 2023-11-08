import 'package:flutter/material.dart';

class GlobalButtonStyle {
  static buttonStyle(Color foregroundColor, Color backgroundColor) {
    return ElevatedButton.styleFrom(
      foregroundColor: foregroundColor,
      backgroundColor: backgroundColor,
      /*minimumSize: const Size.fromHeight(50), //const Size(88, 36),*/
      //minimumSize: Size.fromHeight(10),
      padding: const EdgeInsets.only(right: 16, left: 16),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
    );
  }
}
