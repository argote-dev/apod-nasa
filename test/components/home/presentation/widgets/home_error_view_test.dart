import 'package:apod_app/components/home/presentation/widgets/home_error_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('HomeErrorView should render error message and retry button', (tester) async {
    bool retryCalled = false;
    
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HomeErrorView(
            error: 'Failed to connect',
            onRetry: () => retryCalled = true,
          ),
        ),
      ),
    );

    expect(find.text('Error: Failed to connect'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    
    await tester.tap(find.text('Retry'));
    expect(retryCalled, true);
  });
}
