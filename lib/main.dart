import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'view/weather_page.dart';

void main() {
  /// WHY ProviderScope?
  /// Riverpod providers need a "container" to store state.
  /// ProviderScope creates that container and makes it available to the whole app.
  /// Without this, Riverpod will throw an error when you try to use ref.watch/ref.read.
  runApp(const ProviderScope(child: WeatherApp()));
}

/// Root widget of the application.
/// WHY a separate widget instead of putting MaterialApp in main()?
/// - Cleaner structure
/// - Easier to screenshot and explain in the exam (root widget, app setup).
class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    /// MaterialApp is the top-level widget for a Material Design app.
    /// It provides navigation, theming, and app-wide configuration.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData(useMaterial3: true),

      /// WHY WeatherPage as home?
      /// This is the first screen the user sees.
      home: const WeatherPage(),
    );
  }
}