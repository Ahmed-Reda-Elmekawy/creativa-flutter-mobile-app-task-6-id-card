import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:creativa_flutter_tasks/screens/id_card.dart';

void main() {
  testWidgets('shows the Creativa brand and the card details', (tester) async {
    await tester.binding.setSurfaceSize(const Size(414, 896));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MaterialApp(home: IdCardPage()));

    expect(find.text('Creativa'), findsOneWidget);
    expect(find.text('CREATIVA MANSOURA'), findsOneWidget);
    expect(find.text('Ahmed El-Mekawy'), findsOneWidget);
    expect(find.text('59b8c2e'), findsOneWidget);
    expect(find.text('ahmed.reda.elmeakwy@gmail.com'), findsOneWidget);
  });
}
