import 'dart:io';
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/pdf/pdf_text.dart';
import '../../../../core/utils/bike_image_resolver.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../../core/utils/formatters/money.dart';
import '../../domain/entities/service_visit.dart';

/// The words the PDF needs, resolved by the caller in the app language —
/// keeps this file free of l10n so it builds in a plain test.
class ServiceRecordStrings {
  final String title;
  final String bikeLine;
  final String generatedOn;
  final String colDate;
  final String colOdometer;
  final String colWork;
  final String colShop;
  final String colCost;
  final String totalLine;
  final String footer;
  final String Function(DateTime) formatDate;
  final String Function(double km) formatKm;
  final String Function(ServiceVisit) workOf;
  final String Function(ServiceVisit) shopOf;

  const ServiceRecordStrings({
    required this.title,
    required this.bikeLine,
    required this.generatedOn,
    required this.colDate,
    required this.colOdometer,
    required this.colWork,
    required this.colShop,
    required this.colCost,
    required this.totalLine,
    required this.footer,
    required this.formatDate,
    required this.formatKm,
    required this.workOf,
    required this.shopOf,
  });
}

/// A costed bike note or done to-do, listed in the record as "Other".
class OtherRecordRow {
  final DateTime date;
  final String text;
  final double cost;
  const OtherRecordRow(this.date, this.text, this.cost);
}

/// Printed in the footer, for the buyer who is handed the record.
const kServiceRecordInstallUrl =
    'https://www.blankframe.tech/throttle-iq/install/?c=pdf';

/// A service record a second-hand buyer can read: every visit, oldest
/// first, with receipts appended as photos. CARFAX's resale value, on paper.
///
/// [baseFont] must cover Bengali and ৳ (the bundled Noto Sans Bengali) — the
/// PDF built-ins print blanks for both, see SafeQrScreen._printSticker.
Future<Uint8List> buildServiceRecordPdf({
  required List<ServiceVisit> visits,
  required ServiceRecordStrings s,
  required pw.Font baseFont,
  Future<String?> Function(ServiceVisit visit)? resolveRemoteReceipt,
  List<OtherRecordRow> otherRows = const [],
  String currency = kTaka,
}) async {
  final doc = pw.Document(
    theme: pw.ThemeData.withFont(base: baseFont, bold: baseFont),
  );
  final ordered = List.of(visits)..sort((a, b) => a.date.compareTo(b.date));

  final receipts = <(ServiceVisit, pw.MemoryImage)>[];
  for (final v in ordered) {
    // Through the resolver: iOS moves the app container on update, so a
    // stored absolute path can go stale while the file is still there.
    final path = BikeImageResolver.resolveReceiptSync(
          v.receiptPath,
          receiptId: v.receiptId,
        ) ??
        (resolveRemoteReceipt != null ? await resolveRemoteReceipt(v) : null);
    if (path == null) continue;
    try {
      final f = File(path);
      if (await f.exists()) {
        receipts.add((v, pw.MemoryImage(await f.readAsBytes())));
      }
    } catch (e, st) {
      // A receipt that can't be read is left out, not fatal.
      reportNonFatal(e, st, reason: 'Service record: unreadable receipt');
    }
  }

  // Text is prepared up front: rasterising Bangla is async, the page build
  // is not.
  const margin = 32.0;
  final pageWidth = PdfPageFormat.a4.width - 2 * margin;
  Future<pw.Widget> text(String t, pw.TextStyle style,
          {double? maxWidth, pw.TextAlign? textAlign}) async =>
      (await pdfText(t,
          maxWidth: maxWidth ?? pageWidth,
          style: style,
          textAlign: textAlign))();

  // "PHP 1,234.50" needs more room than "৳1234".
  final costWidth = currency == kTaka ? 50.0 : 75.0;
  String cost(double v) =>
      moneyForPdf(v, currency, taka: (v) => v.toStringAsFixed(0));
  final fixed = {0: 70.0, 1: 60.0, 4: costWidth};
  final flexUnit =
      (pageWidth - fixed.values.reduce((a, b) => a + b)) / (3 + 1.5);
  final widths = [70.0, 60.0, flexUnit * 3, flexUnit * 1.5, costWidth];
  const cellPadding = 5.0;
  const headerStyle = pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold);
  const cellStyle = pw.TextStyle(fontSize: 9);
  Future<List<pw.Widget>> row(List<String> cells, pw.TextStyle style) async => [
        for (var i = 0; i < cells.length; i++)
          await text(cells[i], style,
              maxWidth: widths[i] - 2 * cellPadding,
              textAlign: i == 4 ? pw.TextAlign.right : null),
      ];

  final headers = await row(
      [s.colDate, s.colOdometer, s.colWork, s.colShop, s.colCost], headerStyle);
  final data = [
    for (final v in ordered)
      await row([
        s.formatDate(v.date),
        s.formatKm(v.odometerKm),
        s.workOf(v),
        s.shopOf(v),
        v.totalCost == null ? '' : cost(v.totalCost!),
      ], cellStyle),
    for (final o in otherRows)
      await row([
        s.formatDate(o.date),
        '',
        o.text,
        '',
        cost(o.cost),
      ], cellStyle),
  ];

  const footerStyle = pw.TextStyle(fontSize: 8, color: PdfColors.grey600);
  final footer =
      await pdfText(s.footer, maxWidth: pageWidth, style: footerStyle);

  final body = <pw.Widget>[
    await text(s.title,
        const pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
    pw.SizedBox(height: 4),
    await text(s.bikeLine, const pw.TextStyle(fontSize: 12)),
    await text(s.generatedOn,
        const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
    pw.SizedBox(height: 16),
    pw.TableHelper.fromTextArray(
      headers: headers,
      data: data,
      cellPadding: const pw.EdgeInsets.all(cellPadding),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
      columnWidths: {
        for (final e in fixed.entries) e.key: pw.FixedColumnWidth(e.value),
        2: const pw.FlexColumnWidth(3),
        3: const pw.FlexColumnWidth(1.5),
      },
      cellAlignments: {4: pw.Alignment.centerRight},
    ),
    pw.SizedBox(height: 10),
    await text(s.totalLine,
        const pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
    for (final (v, img) in receipts) ...[
      pw.NewPage(),
      await text('${s.formatDate(v.date)} · ${s.formatKm(v.odometerKm)}',
          const pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 8),
      pw.Image(img, fit: pw.BoxFit.contain, height: 640),
    ],
  ];

  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.all(margin),
    footer: (ctx) => pw.Wrap(spacing: 3, children: [
      footer(),
      pw.UrlLink(
        destination: kServiceRecordInstallUrl,
        child: pw.Text(kServiceRecordInstallUrl, style: footerStyle),
      ),
      pw.Text('· ${ctx.pageNumber}/${ctx.pagesCount}', style: footerStyle),
    ]),
    build: (_) => body,
  ));
  return doc.save();
}
