import 'package:flutter/material.dart';

/// A phone number or @username. Without a direction of its own, Urdu text
/// flips it ("+92 300 1234567" reads "1234567 300 92+"). It still sits at the
/// start edge of the page.
class LtrText extends StatelessWidget {
  const LtrText(this.text,
      {super.key, this.style, this.maxLines, this.overflow});

  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) => Text(text,
      textDirection: TextDirection.ltr,
      textAlign: Directionality.of(context) == TextDirection.rtl
          ? TextAlign.right
          : null,
      maxLines: maxLines,
      overflow: overflow,
      style: style);
}
