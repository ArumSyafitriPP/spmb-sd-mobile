import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spmb_sd_mobile/main.dart';

void main() {
  testWidgets('SPMB SD Mobile menampilkan dashboard', (tester) async {
    await tester.pumpWidget(const SPMBSDApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
