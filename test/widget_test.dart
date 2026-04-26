import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled2/feedback_screen.dart';

void main() {
  testWidgets('Feedback screen loads correctly', (WidgetTester tester) async {

    await tester.pumpWidget(
      MaterialApp(home: FeedbackScreen()),
    );

    expect(find.text('We Value your opinion'), findsOneWidget);

    expect(find.text('Submit Feedback'), findsOneWidget);

    expect(find.byType(TextField), findsOneWidget);

    expect(find.byIcon(Icons.star), findsWidgets);
  });
}