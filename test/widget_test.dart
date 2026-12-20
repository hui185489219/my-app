import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my-app/main.dart';

void main() {
  testWidgets('首页显示 Hello, Flutter!', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Hello, Flutter!'), findsOneWidget);
  });
}
