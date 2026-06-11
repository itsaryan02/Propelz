import 'package:flutter_test/flutter_test.dart';
import 'package:propelz/main.dart'; // ✅ check your package name

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const PropelzApp());

    expect(find.text("Login"), findsOneWidget);
  });
}
