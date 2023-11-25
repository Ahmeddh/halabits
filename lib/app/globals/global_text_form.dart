import 'package:flutter/material.dart';

class GlobalTextForm {
  static textForm(String hintText, String errorText, TextInputType keyboardType,
      Function onChanged, bool readOnly) {
    return TextFormField(
      readOnly: readOnly,
      validator: (value) {
        if (value!.isEmpty) {
          return errorText;
        }
        return null;
      },
      onChanged: (text) {
        onChanged(text);
      },
      keyboardType: keyboardType,
      decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: hintText,
          errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: Colors.redAccent)),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: Colors.blueAccent))),
    );
  }
}
