import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/weather.dart';
import '../services/weather_api.dart';
import '../platform/platform_info.dart';

/// STATE in Flutter:
/// - "State" = data that can change over time and affects what the UI shows.
/// - In this app, state is WeatherState? wrapped in AsyncValue:
///    - loading -> show spinner
///    - data    -> show weather cards
///    - error   -> show error text
/// PROVIDER = Riverpod building block (slides).
/// - Separates UI from business logic
/// - Centralizes state management
/// - AsyncValue provides a clean pattern for async operations
///
/// PROVIDER = Riverpod building block (Dependency Injection).
/// WHY Provider here?
/// - ViewModel should not create services directly inside methods (tighter coupling).
/// - Provider makes WeatherApi easy to swap/mocking/testing.
///
///
/// WHY? Dependency Injection: lets the ViewModel access WeatherApi cleanly.
/// /// WHY combine weather + osInfo?
/// - Weather demonstrates networking
///- OS info demonstrates MethodChannel (Flutter channels requirement)
final weatherApiProvider = Provider<WeatherApi>((ref) => WeatherApi());

/// Combined UI state:
/// We show both weather (networking) + OS info (from MethodChannel) in the UI.
/// (Flutter channels requirement)
class WeatherState {
  final Weather weather;
  final String osInfo;

  const WeatherState({
    required this.weather,
    required this.osInfo,
  });
}

/// ASYNC VIEWMODEL
/// WHY AsyncNotifierProvider?
/// - Our logic includes network + channel calls (async)
/// - Riverpod gives AsyncValue automatically: loading/data/error
///
/// - We do async tasks: HTTP + MethodChannel calls
/// - AsyncValue handles loading/data/error states automatically
class WeatherVm extends AsyncNotifier<WeatherState?> {
  @override
  Future<WeatherState?> build() async {
    // Initial state: nothing loaded yet.
    return null;
  }

  /// Called when user presses "Search".
  /// WHY keep logic here, not in the UI?
  /// - MVVM: View (widgets) should stay simple; ViewModel handles logic.
  /// Triggered when user presses Search.
  Future<void> searchCity(String city) async {
    final trimmed = city.trim();
    if (trimmed.isEmpty) return;

    // 1) Set loading so UI can show progress indicator.
    state = const AsyncValue.loading();

    // 2) AsyncValue.guard converts exceptions into AsyncValue.error automatically.
    state = await AsyncValue.guard(() async {
      final api = ref.read(weatherApiProvider);

      // Network call: Fetch weather from Open-Meteo
      final weather = await api.fetchWeatherForCity(trimmed);

      // Channel call (from native platform via MethodChannel)
      final osInfo = await PlatformInfo.getOsInfo();

      return WeatherState(weather: weather, osInfo: osInfo);
    });
  }
}

/// Provider used by the UI.
/// The UI will "watch" this provider and rebuild when state changes (reactivity).
final weatherVmProvider =
AsyncNotifierProvider<WeatherVm, WeatherState?>(WeatherVm.new);

//what is state? WeatherState changes over time
//How does UI update? re.watch rebuild when provider changes
//AsyncValue? loading/data/error