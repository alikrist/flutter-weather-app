import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/weather.dart';
import '../services/weather_api.dart';
import '../platform/platform_info.dart';

/// PROVIDER = Riverpod building block (slides).
/// WHY? Dependency Injection: lets the ViewModel access WeatherApi cleanly.
final weatherApiProvider = Provider<WeatherApi>((ref) => WeatherApi());

/// Combined UI state:
/// We show both weather + OS info (from channel) in the UI.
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
class WeatherVm extends AsyncNotifier<WeatherState?> {
  @override
  Future<WeatherState?> build() async {
    // Initial state: nothing loaded yet.
    return null;
  }

  /// Triggered when user presses Search.
  Future<void> searchCity(String city) async {
    final trimmed = city.trim();
    if (trimmed.isEmpty) return;

    // 1) Set loading so UI can show progress indicator.
    state = const AsyncValue.loading();

    // 2) AsyncValue.guard converts exceptions into AsyncValue.error automatically.
    state = await AsyncValue.guard(() async {
      final api = ref.read(weatherApiProvider);

      // Network call
      final weather = await api.fetchWeatherForCity(trimmed);

      // Channel call (native)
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