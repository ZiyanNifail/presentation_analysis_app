import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:presentation_analysis_app/src/features/dashboard/presentation/dashboard_screen.dart';
import 'package:presentation_analysis_app/src/features/dashboard/presentation/widgets/metric_card.dart';
import 'package:presentation_analysis_app/src/features/dashboard/presentation/widgets/start_practice_button.dart';

void main() {
  testWidgets('Dashboard UI renders correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(home: DashboardScreen()));

    // Verify Welcome Text
    expect(find.text('Welcome back, Student!'), findsOneWidget);

    // Verify Metric Cards
    expect(find.byType(MetricCard), findsNWidgets(3));
    expect(find.text('Band Score'), findsOneWidget);
    expect(find.text('Practice Hours'), findsOneWidget);
    expect(find.text('Total Sessions'), findsOneWidget);

    // Verify Start Practice Button
    expect(find.byType(StartPracticeButton), findsOneWidget);
    expect(find.text('Start New Practice'), findsOneWidget);
  });
}
