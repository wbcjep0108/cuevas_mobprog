// Smoke test: the app builds and shows the newsfeed.
import 'package:flutter_test/flutter_test.dart';
import 'package:cuevas_mobprog/main.dart';

void main() {
  testWidgets('app builds and shows a post author', (WidgetTester tester) async {
    await tester.pumpWidget(const MainApp());

    expect(find.text('Jennifer Cuevas'), findsOneWidget);
  });
}