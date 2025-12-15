import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:weather_app/main.dart';

void main() {
  testWidgets('Weather app loads', (WidgetTester tester) async {
    // ProviderScope is REQUIRED because the app uses Riverpod
    //required for providers to work
    await tester.pumpWidget(
      const ProviderScope(
        child: WeatherApp(),
      ),
    );

    // Verify the app shows the WeatherPage, main title exists
    expect(find.text('Weather App'), findsOneWidget);
  });
}
