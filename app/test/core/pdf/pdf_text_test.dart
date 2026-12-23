import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:throttleiq/core/pdf/pdf_text.dart';
import 'package:throttleiq/features/maintenance/data/services/service_record_pdf.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/domain/entities/service_visit.dart';
import 'package:throttleiq/features/profile/presentation/utils/safe_qr_sticker.dart';
import 'package:throttleiq/features/ride/data/ride_report_pdf.dart';
import 'package:throttleiq/l10n/app_localizations_bn.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const asset = 'assets/fonts/NotoSansBengali-Variable.ttf';
  setUpAll(() async {
    await (FontLoader('NotoSansBengali')..addFont(rootBundle.load(asset)))
        .load();
  });

  test('Latin and a lone taka sign stay real PDF text', () async {
    for (final t in ['Total: 3 visits', '৳1500', '']) {
      expect((await pdfText(t, maxWidth: 100))(), isA<pw.Text>(), reason: t);
    }
  });

  test('Bangla is drawn as an image, wrapped to the width given', () async {
    final w = (await pdfText('জরুরি মেডিকেল তথ্য ' * 6, maxWidth: 100))();
    final image = w as pw.Image;
    expect(image.width, lessThanOrEqualTo(101));
    expect(image.height, greaterThan(24), reason: 'more than one line');
  });

  // Bangla set as PDF text would leave no image in the file.
  void expectPdfWithImage(List<int> bytes) {
    final s = String.fromCharCodes(bytes);
    expect(s, startsWith('%PDF'));
    expect(s, matches(RegExp(r'/Subtype\s*/Image[^A-Za-z]')));
  }

  test('SafeQR sticker builds in Bangla', () async {
    final l = AppLocalizationsBn();
    expectPdfWithImage(await buildSafeQrStickerPdf(
      payload: 'THROTTLEIQ SAFE-QR',
      title: l.safeQrStickerTitle,
      caption: l.safeQrStickerCaption,
      baseFont: pw.Font.ttf(await rootBundle.load(asset)),
    ));
  });

  test('ride report and service record build in Bangla', () async {
    final report = await buildRideReportPdf(
      const RideReport(
        title: 'রাইড রিপোর্ট',
        subtitle: '22 Dec 2026',
        stats: [('দূরত্ব', '12.0 km')],
        routeTitle: 'রুট',
        speedTitle: 'গতি',
        gTitle: 'জি-ফোর্স',
        skillsTitle: 'দক্ষতা',
        route: [(90.4, 23.8), (90.5, 23.9)],
        speedsKmh: [0, 40],
        gTrace: [(0.2, -0.4)],
        skills: [('ব্রেকিং', 80)],
      ),
      baseFont: pw.Font.ttf(await rootBundle.load(asset)),
    );
    expectPdfWithImage(report);

    final date = DateTime(2026, 12, 1);
    final record = await buildServiceRecordPdf(
      visits: [
        ServiceVisit('v', [
          MaintenanceEntity(
              id: 'l',
              bikeId: 'b',
              serviceType: ServiceType.oilChange,
              date: date,
              odometerKm: 1200,
              cost: 500,
              createdAt: date),
        ]),
      ],
      otherRows: [OtherRecordRow(date, 'নতুন আয়না লাগানো হয়েছে', 350)],
      baseFont: pw.Font.ttf(await rootBundle.load(asset)),
      s: ServiceRecordStrings(
        title: 'সার্ভিস রেকর্ড',
        bikeLine: 'Gixxer · 1,200 km',
        generatedOn: 'তৈরি: ১ ডিসেম্বর',
        colDate: 'তারিখ',
        colOdometer: 'ওডোমিটার',
        colWork: 'কাজ',
        colShop: 'দোকান',
        colCost: 'খরচ',
        totalLine: 'মোট: ৳850',
        footer: 'মালিকের নিজের রেকর্ড থেকে ThrottleIQ দিয়ে তৈরি',
        formatDate: (_) => '১ ডিসেম্বর ২০২৬',
        formatKm: (km) => '${km.round()} km',
        workOf: (_) => 'ইঞ্জিন অয়েল বদল',
        shopOf: (_) => 'রহিম মোটরস · স্থানীয় ওয়ার্কশপ',
      ),
    );
    expectPdfWithImage(record);
  });
}
