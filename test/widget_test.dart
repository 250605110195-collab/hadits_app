
import 'package:flutter_test/flutter_test.dart';
import 'package:hadits_app/main.dart';

void main() {
  testWidgets('Aplikasi Hadits berhasil dijalankan', (WidgetTester tester) async {
    await tester.pumpWidget(const HaditsApp());

    expect(find.byType(HaditsApp), findsOneWidget);
  });
}
