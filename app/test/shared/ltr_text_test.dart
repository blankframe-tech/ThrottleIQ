import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/shared/widgets/ltr_text.dart';

void main() {
  testWidgets('a phone number reads left to right on a right-to-left page',
      (tester) async {
    const phone = '+92 300 1234567';
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.rtl,
      child: SizedBox(width: 800, child: LtrText(phone)),
    ));
    final text = tester.renderObject<RenderParagraph>(find.byType(RichText));
    double x(int i) => text
        .getBoxesForSelection(TextSelection(baseOffset: i, extentOffset: i + 1))
        .single
        .left;
    expect(x(0), lessThan(x(1))); // the + leads
    expect(x(4), lessThan(x(8))); // 300 before 1234567
    // Still at the start edge, which is the right one here.
    expect(x(phone.length - 1), greaterThan(400));
  });
}
