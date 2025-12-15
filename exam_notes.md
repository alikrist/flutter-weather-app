# Weather App – Exam Notes (Widgets + MVVM + Riverpod + Channels)

## Goal of the assignment
Build a simple Weather App using Flutter and demonstrate:
1) Widgets
2) Flutter architecture (MVVM)
3) State management (Riverpod)
4) Flutter channels (MethodChannel)

---

## Project Structure (Architecture: MVVM)
**Why structure matters:** In written exam (no IDE), folder layout helps you locate features fast.

lib/
- model/      -> Data classes (no UI, no networking)
- services/   -> Networking / API logic (no UI)
- viewmodel/  -> State + business logic (Riverpod)
- view/       -> UI widgets (Scaffold, TextField, Cards)
- platform/   -> MethodChannel Dart side (Flutter -> native)

Mapping to MVVM:
- Model:      lib/model/weather.dart
- View:       lib/view/weather_page.dart
- ViewModel:  lib/viewmodel/weather_vm.dart
- Services:   lib/services/weather_api.dart
- Platform:   lib/platform/platform_info.dart

---

## 1) Widgets (Flutter UI)
**Files:**
- lib/main.dart
- lib/view/weather_page.dart

**Widgets used and why:**
- MaterialApp: top-level Material design app configuration
- Scaffold: screen layout (AppBar + body)
- AppBar: title in top bar
- Padding / SizedBox: spacing and layout
- Column: vertical layout
- TextField: user input (city)
- ElevatedButton: triggers search action
- Expanded + ListView: scrollable content area
- Card + ListTile: clean display of weather results
- CircularProgressIndicator: loading state UI

**What to screenshot in exam:**
- `WeatherPage.build()` showing Scaffold + TextField + Button + Cards

---

## 2) State Management (Riverpod)
**Files:**
- lib/main.dart
- lib/viewmodel/weather_vm.dart
- lib/view/weather_page.dart

**Concepts used:**
- ProviderScope: enables Riverpod container (global provider storage)
- Provider (weatherApiProvider): dependency injection (WeatherApi instance)
- AsyncNotifierProvider: ViewModel that performs async work
- AsyncValue: represents states: loading / data / error
- ref.watch(provider): UI listens to provider and rebuilds automatically
- ref.read(provider.notifier): call methods (actions) without listening

**Why Riverpod:**
- Separates UI from logic
- Centralized state makes UI reactive
- AsyncValue makes it easy to show loading/error/data in UI

**What to screenshot:**
- ProviderScope in main.dart
- AsyncNotifierProvider + AsyncValue.guard in weather_vm.dart
- `weatherAsync.when(...)` in weather_page.dart

---

## 3) Networking (HTTP + async/await)
**File:**
- lib/services/weather_api.dart

**What happens:**
- Calls Open-Meteo geocoding API: city -> lat/lon
- Calls Open-Meteo forecast API: lat/lon -> current weather

**Async:**
- Uses async/await (non-blocking UI)
- Errors thrown as exceptions -> handled by AsyncValue.guard

**What to screenshot:**
- `fetchWeatherForCity()` showing async calls and JSON parsing
- Mention: async prevents UI blocking

---

## 4) Flutter Channels (MethodChannel)
**Why channels exist:**
Flutter (Dart) cannot directly access some platform APIs.
MethodChannel bridges Dart <-> native code.

**Dart side file:**
- lib/platform/platform_info.dart
  Channel name: `exam.platform/info`
  Method: `getOsInfo`

**Native implementations:**
- Android: android/app/src/main/kotlin/.../MainActivity.kt
- macOS: macos/Runner/MainFlutterWindow.swift

**Important rule:**
Channel name and method name must match EXACTLY on both sides,
otherwise you get MissingPluginException.

**What to screenshot:**
- Dart: MethodChannel name + invokeMethod('getOsInfo')
- Native: handler for "getOsInfo" returning OS version

---

## 5) Platform permissions (macOS sandbox)
**Why it was needed:**
macOS sandbox blocks outgoing network calls unless enabled.

**Files:**
- macos/Runner/DebugProfile.entitlements
- macos/Runner/Release.entitlements
  Add:
- com.apple.security.network.client = true

**What to screenshot:**
- entitlements key + the earlier SocketException error (optional) to explain fix

---

## Exam Q/A quick answers (short)
**Q: What is MVVM in your app?**
A: Model = Weather data class, View = WeatherPage widgets, ViewModel = WeatherVm (Riverpod),
Service = WeatherApi (HTTP), Platform = PlatformInfo (MethodChannel).

**Q: How does UI update when data changes?**
A: UI uses ref.watch(weatherVmProvider). When state changes, widget rebuilds automatically.

**Q: What is AsyncValue?**
A: A Riverpod type representing loading/data/error states for async operations.

**Q: What is MethodChannel?**
A: A Flutter channel for calling native platform code from Dart and receiving a result.

---

## What to do in exam quickly (no IDE)
1) Screenshot folder structure (shows architecture)
2) Screenshot WeatherPage widgets
3) Screenshot Riverpod AsyncValue.when + ViewModel
4) Screenshot MethodChannel Dart + native file
5) (Optional) screenshot entitlements if asked about platform permissions

## Modified files 
1) lib/main.dart - replaced counter app with ProviderScope + WeatherApp
2) test/widget_test.dart - either removed/disabled or updated; default counter test no longer fits
3) added mvvm files: lib/model/weather.dart, lib/services/weather_api.dart, lib/viewmodel/weather_vm.dart,lib/view/weather_page.dart,lib/platform/platform_info.dart
4) Added/Modified for Flutter Channels (native) - 
- Android: android/app/src/main/kotlin/.../MainActivity.kt
- macOS: macos/Runner/MainFlutterWindow.swift
5) Modified for macOS internet permission
- macos/Runner/DebugProfile.entitlements
- macos/Runner/Release.entitlements
6) (Optional check for Android permission if needed)
- android/app/src/main/AndroidManifest.xml (ensure INTERNET permission)