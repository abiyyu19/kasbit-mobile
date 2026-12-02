// Ignore for testing purposes
// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:kasbit/app/app.dart';
import 'package:kasbit/features/home/home.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('KasbitApp', () {
    testWidgets('renders MaterialApp.router and HomePage', (tester) async {
      await tester.pumpWidget(KasbitApp());
      await tester.pumpAndSettle();
      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(HomePage), findsOneWidget);
    });
  });
}
