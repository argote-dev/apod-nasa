import 'package:apod_app/components/home/presentation/widgets/apod_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ApodDetails should render title, date, copyright and explanation', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ApodDetails(
            title: 'Moon Landing',
            date: '1969-07-20',
            copyright: 'NASA',
            explanation: 'That\'s one small step for man...',
          ),
        ),
      ),
    );

    expect(find.text('Moon Landing'), findsOneWidget);
    expect(find.text('1969-07-20 © NASA'), findsOneWidget);
    expect(find.text('That\'s one small step for man...'), findsOneWidget);
  });
}
