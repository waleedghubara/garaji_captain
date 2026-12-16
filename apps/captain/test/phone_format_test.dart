import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:garaji_core/garaji_core.dart';

void main() {
  testWidgets('phone field shows digits without the country trunk zero', (
    tester,
  ) async {
    final controller = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: PhoneField(controller: controller)),
      ),
    );

    await tester.enterText(find.byType(TextFormField), '07712345678');

    expect(controller.text, '7712345678');
    expect(PhoneFormat.normalizeIraq(controller.text), '07712345678');
    expect(find.text('+964'), findsOneWidget);

    controller.dispose();
  });

  test('normalizes Iraqi national and international numbers for the API', () {
    const nationalNumber = '07712345678';

    expect(PhoneFormat.normalizeIraq(nationalNumber), nationalNumber);
    expect(PhoneFormat.normalizeIraq('7712345678'), nationalNumber);
    expect(PhoneFormat.normalizeIraq('+9647712345678'), nationalNumber);
    expect(PhoneFormat.normalizeIraq('+96407712345678'), nationalNumber);
    expect(PhoneFormat.toInternational(nationalNumber), '9647712345678');
  });
}
