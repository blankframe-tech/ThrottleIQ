import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Text the bundled face can't set as PDF text: Arabic and the Indic scripts
/// need shaping, and it has no Thai, Vietnamese or Japanese glyphs. ৳ (U+09F3) and its sibling ৲ are left
/// out: a lone currency glyph needs no shaping.
final _needsRaster =
    RegExp(r'[\u01A0-\u01B0\u0600-\u06FF\u0900-\u09F1\u09F4-\u0E7F\u1EA0-\u1EFF'
        r'\u3000-\u30FF\u3400-\u9FFF\uFF00-\uFFEF]');

final _arabic = RegExp(r'[\u0600-\u06FF]');

const _pixelsPerPoint = 4.0; // 288 dpi on paper

/// `package:pdf` has no Indic shaping, so Bangla set as PDF text prints with
/// vowel signs on the wrong side and conjuncts split apart. A string holding
/// such a script is drawn by Flutter's own text engine (the
/// phone's fonts fill in what the bundled face lacks) and embedded as an image;
/// anything else stays real PDF text.
///
/// Returns a builder, to be called once for each place the text appears.
/// [maxWidth] is in PDF points: the image is wrapped here, not by the page.
Future<pw.Widget Function()> pdfText(
  String text, {
  required double maxWidth,
  pw.TextStyle style = const pw.TextStyle(),
  pw.TextAlign? textAlign,
}) async {
  if (!_needsRaster.hasMatch(text)) {
    return () => pw.Text(text, style: style, textAlign: textAlign);
  }
  final bold = style.fontWeight == pw.FontWeight.bold;
  // Room for glyphs that overhang their advance width (a final reph).
  final pad = (style.fontSize ?? 12) * 0.2;
  final painter = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(
        fontFamily: 'NotoSansBengali',
        fontSize: style.fontSize ?? 12, // the PDF default size
        color: Color((style.color ?? PdfColors.black).toInt()),
        fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        // The bundled face is variable: weight is an axis.
        fontVariations: [ui.FontVariation('wght', bold ? 700 : 400)],
      ),
    ),
    textAlign: switch (textAlign) {
      pw.TextAlign.center => TextAlign.center,
      pw.TextAlign.right => TextAlign.right,
      _ => TextAlign.start,
    },
    textDirection:
        _arabic.hasMatch(text) ? TextDirection.rtl : TextDirection.ltr,
  )..layout(maxWidth: maxWidth - 2 * pad);
  final width = ((painter.width + 2 * pad) * _pixelsPerPoint).ceil();
  final height = (painter.height * _pixelsPerPoint).ceil();
  final recorder = ui.PictureRecorder();
  painter.paint(Canvas(recorder)..scale(_pixelsPerPoint), Offset(pad, 0));
  final picture = recorder.endRecording();
  final image = await picture.toImage(width, height);
  final data =
      await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
  image.dispose();
  picture.dispose();
  painter.dispose();
  if (data == null) throw StateError('Could not rasterise PDF text');
  final raster = pw.RawImage(
      bytes: data.buffer.asUint8List(), width: width, height: height);
  return () => pw.Image(raster,
      width: width / _pixelsPerPoint, height: height / _pixelsPerPoint);
}
