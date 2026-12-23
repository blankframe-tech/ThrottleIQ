import 'package:flutter/services.dart';

/// Caps a field the way firestore.rules' `string.size()` counts it: in code
/// points. `maxLength` counts grapheme clusters, so Bangla text under it could
/// still be refused. No counter is shown.
class CodePointLimit extends TextInputFormatter {
  final int max;
  const CodePointLimit(this.max);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.runes.length <= max) return newValue;
    // Already full: refuse the edit rather than cut the end and move the cursor.
    if (oldValue.text.runes.length >= max) return oldValue;
    final text = String.fromCharCodes(newValue.text.runes.take(max));
    return TextEditingValue(
        text: text, selection: TextSelection.collapsed(offset: text.length));
  }
}
