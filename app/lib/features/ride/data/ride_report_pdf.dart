import 'dart:math' as math;
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/pdf/pdf_text.dart';

/// Everything on the one-ride telemetry report, already worded by the caller,
/// so this file stays free of l10n.
class RideReport {
  final String title;
  final String subtitle;
  final List<(String, String)> stats;
  final String routeTitle;
  final String speedTitle;
  final String gTitle;
  final String skillsTitle;

  /// (longitude, latitude).
  final List<(double, double)> route;
  final List<double> speedsKmh;

  /// (lateral, longitudinal) G.
  final List<(double, double)> gTrace;
  final List<(String, int)> skills;

  const RideReport({
    required this.title,
    required this.subtitle,
    required this.stats,
    required this.routeTitle,
    required this.speedTitle,
    required this.gTitle,
    required this.skillsTitle,
    required this.route,
    required this.speedsKmh,
    required this.gTrace,
    required this.skills,
  });
}

/// [baseFont] must cover Bengali (the bundled Noto Sans Bengali).
Future<Uint8List> buildRideReportPdf(RideReport r, {pw.Font? baseFont}) async {
  final doc = pw.Document(
      theme: baseFont == null
          ? null
          : pw.ThemeData.withFont(base: baseFont, bold: baseFont));
  Future<pw.Widget> text(String t, double size,
          {PdfColor? color, double? maxWidth}) async =>
      (await pdfText(t,
          maxWidth: maxWidth ?? PdfPageFormat.a4.availableWidth,
          style: pw.TextStyle(fontSize: size, color: color)))();
  Future<pw.Widget> heading(String t) async => pw.Padding(
      padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
      child: await text(t, 13));

  // Built up front: rasterising Bangla is async, the page build is not.
  final body = <pw.Widget>[
    await text(r.title, 22),
    await text(r.subtitle, 10, color: PdfColors.grey700),
    pw.SizedBox(height: 10),
    pw.Wrap(spacing: 18, runSpacing: 8, children: [
      for (final (label, value) in r.stats)
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            await text(value, 14),
            await text(label, 8, color: PdfColors.grey700),
          ],
        ),
    ]),
    if (r.route.length > 1) ...[
      await heading(r.routeTitle),
      _route(r.route),
    ],
    if (r.speedsKmh.length > 1) ...[
      await heading(r.speedTitle),
      _speeds(r.speedsKmh),
    ],
    if (r.gTrace.isNotEmpty) ...[
      await heading(r.gTitle),
      _gCircle(r.gTrace),
    ],
    if (r.skills.isNotEmpty) ...[
      await heading(r.skillsTitle),
      for (final (label, score) in r.skills)
        pw.Row(children: [
          // A Bangla label is an image: a bare SizedBox would not hold 130.
          pw.Container(
              width: 130,
              alignment: pw.Alignment.centerLeft,
              child: await text(label, 10, maxWidth: 130)),
          pw.Container(width: score * 2.5, height: 8, color: PdfColors.orange),
          pw.SizedBox(width: 6),
          pw.Text('$score', style: const pw.TextStyle(fontSize: 10)),
        ]),
    ],
  ];

  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    build: (_) => body,
  ));
  return doc.save();
}

/// The route's shape alone, no map tiles. PDF y grows upwards, like latitude.
pw.Widget _route(List<(double, double)> route) => pw.CustomPaint(
      size: const PdfPoint(480, 220),
      painter: (canvas, size) {
        final lngs = route.map((p) => p.$1);
        final lats = route.map((p) => p.$2);
        final minX = lngs.reduce(math.min), minY = lats.reduce(math.min);
        // A degree of longitude is shorter than one of latitude.
        final k = math.cos(minY * math.pi / 180);
        final w = math.max((lngs.reduce(math.max) - minX) * k, 1e-6);
        final h = math.max(lats.reduce(math.max) - minY, 1e-6);
        final scale = math.min(size.x / w, size.y / h);
        double x((double, double) p) => (p.$1 - minX) * k * scale;
        double y((double, double) p) => (p.$2 - minY) * scale;
        canvas
          ..setStrokeColor(PdfColors.orange)
          ..setLineWidth(1.5)
          ..moveTo(x(route.first), y(route.first));
        for (final p in route.skip(1)) {
          canvas.lineTo(x(p), y(p));
        }
        canvas.strokePath();
      },
    );

pw.Widget _speeds(List<double> speeds) => pw.CustomPaint(
      size: const PdfPoint(480, 90),
      painter: (canvas, size) {
        final top = math.max(speeds.reduce(math.max), 1.0);
        double x(int i) => i / (speeds.length - 1) * size.x;
        canvas
          ..setStrokeColor(PdfColors.blue)
          ..setLineWidth(1)
          ..moveTo(0, speeds.first / top * size.y);
        for (var i = 1; i < speeds.length; i++) {
          canvas.lineTo(x(i), speeds[i] / top * size.y);
        }
        canvas.strokePath();
      },
    );

/// Rings at 0.5 g and 1 g.
pw.Widget _gCircle(List<(double, double)> trace) => pw.CustomPaint(
      size: const PdfPoint(160, 160),
      painter: (canvas, size) {
        final c = size.x / 2;
        const full = 70.0;
        canvas
          ..setStrokeColor(PdfColors.grey400)
          ..drawEllipse(c, c, full, full)
          ..drawEllipse(c, c, full / 2, full / 2)
          ..strokePath()
          ..setFillColor(PdfColors.orange);
        for (final (lat, lon) in trace) {
          canvas
            ..drawEllipse(c + lat.clamp(-1.0, 1.0) * full,
                c + lon.clamp(-1.0, 1.0) * full, 1, 1)
            ..fillPath();
        }
      },
    );
