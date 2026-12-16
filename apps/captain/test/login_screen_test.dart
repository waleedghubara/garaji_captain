import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:garaji_captain/features/auth/login_screen.dart';

void main() {
  testWidgets('login offers OTP without a password method', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: LoginScreen())),
    );

    expect(find.text('إرسال الرمز'), findsOneWidget);
    expect(find.text('كلمة المرور'), findsNothing);
  });
}
