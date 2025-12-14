# weather_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

# Weather App (Flutter)

This project is a simple Weather App built using Flutter.
It was created as part of a university assignment and demonstrates
core Flutter concepts covered in lectures.

## Features
- Search weather by city name
- Display current temperature and wind speed
- Display operating system information using Flutter Channels

## Concepts Demonstrated

### 1. Widgets
- MaterialApp
- Scaffold
- AppBar
- TextField
- ElevatedButton
- Card
- ListView

All UI code is located in:  
`lib/view/weather_page.dart`

### 2. Flutter Architecture (MVVM)
This project follows a simplified MVVM architecture:

- **Model** → `lib/model/weather.dart`
- **View** → `lib/view/weather_page.dart`
- **ViewModel** → `lib/viewmodel/weather_vm.dart`
- **Service layer** → `lib/services/weather_api.dart`

This separation keeps UI, business logic, and data handling independent.

### 3. State Management (Riverpod)
- Riverpod is used for state management
- `AsyncNotifierProvider` manages async state
- `AsyncValue` handles:
    - loading
    - data
    - error

Key files:
- `lib/viewmodel/weather_vm.dart`
- `lib/main.dart`

### 4. Flutter Channels
- MethodChannel is used to communicate with native Android code
- The app retrieves OS information from the native platform

Key files:
- Dart side → `lib/platform/platform_info.dart`
- Android side → `android/app/src/main/kotlin/.../MainActivity.kt`

# Exam Reference Notes – Weather App

## Widgets
File: lib/view/weather_page.dart
Examples:
- Scaffold → page structure
- TextField → user input
- ElevatedButton → trigger state change
- Card/ListTile → display weather data

## Architecture (MVVM)
- Model → lib/model/weather.dart
- View → lib/view/weather_page.dart
- ViewModel → lib/viewmodel/weather_vm.dart
- Service → lib/services/weather_api.dart

## State Management
- ProviderScope → lib/main.dart
- AsyncNotifierProvider → weatherVmProvider
- AsyncValue.when() → loading/data/error UI

## Flutter Channels
- Dart side → lib/platform/platform_info.dart
- Native side → android/app/src/main/kotlin/.../MainActivity.kt

Method used:
- getOsInfo
- 
## How to Run
```bash
flutter pub get
flutter run