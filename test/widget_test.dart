// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:app_lapor/main.dart';
import 'package:app_lapor/state/app_state.dart';

void main() {
  testWidgets('LaporJalan login screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(),
        child: const LaporJalanApp(),
      ),
    );

    // Verify that the login screen displays the correct text.
    expect(find.text('LaporJalan'), findsOneWidget);
    expect(find.text('Masuk sebagai pengguna biasa'), findsOneWidget);
  });
}
