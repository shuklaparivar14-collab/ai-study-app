import 'package:flutter_test/flutter_test.dart';
import 'package:ai_study_app/main.dart';

void main() {
  testWidgets('Dashboard loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const AALearningApp());

    expect(find.text('Welcome back.'), findsOneWidget);
    expect(find.text('Your Entire Learning Universe.'), findsOneWidget);
  });
}