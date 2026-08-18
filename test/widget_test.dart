import 'package:doctor/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('SplashView branding test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that SplashView renders the Doctor Hunt logo/text.
    expect(find.text('Doctor Hunt'), findsOneWidget);

    // Let the SplashView delayed timer complete and allow GoRouter to redirect.
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
  });
}

