
import 'package:flutter_test/flutter_test.dart';
import 'package:piposmart_app/main.dart';

void main() {
  testWidgets('Piposmart login screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const PiposmartApp());

    expect(find.text('PIPOSMART'), findsOneWidget);
    expect(find.text('Selamat Datang'), findsOneWidget);
    expect(find.text('MASUK'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
  });
}
