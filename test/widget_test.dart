import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iqra_equestrian_schools/core/constants/app_constants.dart';

void main() {
  testWidgets('App constants render in RTL shell', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(body: Text(AppConstants.appName)),
        ),
      ),
    );

    expect(find.text(AppConstants.appName), findsOneWidget);
  });
}
