import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Bengali letters and signs. ৳ (U+09F3) and its sibling ৲ are left out: a
/// lone currency glyph needs no shaping.
final _bengali = RegExp(r'[\u0980-\u09F1\u09F4-\u09FF]');

const _pixelsPerPoint = 4.0; // 288 dpi on paper

/// `package:pdf` has no Indic shaping, so Bangla set as PDF text prints with
/// vowel signs on the wrong side and conjuncts split apart. A string holding
/// Bengali is drawn by Flutter's own text engine and embedded as an image;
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
  if (!_bengali.hasMatch(text)) {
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
      _ => TextAlign.left,
    },
    textDirection: TextDirection.ltr,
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
