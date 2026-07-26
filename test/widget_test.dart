import 'package:flutter_test/flutter_test.dart';
import 'package:project_setup/features/main_app.dart';

void main() {
  testWidgets('Sanity build smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MainApp());
  });
}
