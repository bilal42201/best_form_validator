import 'package:flutter/services.dart';

/// A `TextInputFormatter` that auto-formats a phone number based on a generic pattern.
///
/// Note: Since exact formatting rules vary wildly by country, this applies a standardized
/// spacing strategy (e.g. `+XXX XXX XXX XXX`) which improves readability generically.
/// To use strict country-based formats, an external library like `libphonenumber` is recommended.
///
/// Example:
/// ```dart
/// TextFormField(
///   inputFormatters: [PhoneInputFormatter()],
///   keyboardType: TextInputType.phone,
/// )
/// ```
class PhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty || !newValue.composing.isCollapsed) {
      return newValue;
    }

    // Remove any non-digit/non-plus characters.
    final ignored = RegExp(r'[^\d+]');
    final sanitizedText = newValue.text.replaceAll(ignored, '');

    // Basic spacing logic: "+XXX XXX XXX XXX"
    final buffer = StringBuffer();
    int digitCount = 0;

    for (int i = 0; i < sanitizedText.length; i++) {
      final char = sanitizedText[i];
      if (char == '+') {
        buffer.write(char);
      } else {
        buffer.write(char);
        digitCount++;

        // Apply generic groups of 3 or 4 digits
        if ((digitCount == 3 || digitCount == 6 || digitCount == 9) &&
            i != sanitizedText.length - 1) {
          buffer.write(' ');
        }
      }
    }

    final formattedStr = buffer.toString();
    // Preserve the number of significant characters before each endpoint.
    int mapOffset(int offset) {
      if (offset < 0 || offset >= newValue.text.length) {
        return formattedStr.length;
      }
      final prefix = newValue.text.substring(0, offset);
      var remaining = prefix.replaceAll(ignored, '').length;
      var position = 0;
      while (remaining > 0 && position < formattedStr.length) {
        if (formattedStr[position] != ' ') remaining--;
        position++;
      }
      if (prefix.endsWith(' ') && formattedStr.startsWith(' ', position)) {
        position++;
      }
      return position;
    }

    return TextEditingValue(
      text: formattedStr,
      selection: newValue.selection.copyWith(
        baseOffset: mapOffset(newValue.selection.baseOffset),
        extentOffset: mapOffset(newValue.selection.extentOffset),
      ),
    );
  }
}
