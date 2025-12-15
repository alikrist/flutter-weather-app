import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/weather_vm.dart';

/// VIEW (Widgets)
/// WHY ConsumerStatefulWidget?
/// - Stateful: we use a TextEditingController (local widget state)
/// - Consumer: we need WidgetRef (Riverpod) to watch/read providers
class WeatherPage extends ConsumerStatefulWidget {
  const WeatherPage({super.key});

  @override
  ConsumerState<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends ConsumerState<WeatherPage> {
  final _cityController = TextEditingController();

  @override
  void dispose() {
    // Always dispose controllers to avoid memory leaks.
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // WATCH = rebuild UI when provider changes (slides: reactivity).
    final weatherAsync = ref.watch(weatherVmProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Widgets examples: TextField, SizedBox, ElevatedButton, Card, ListTile...
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'City',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // READ = access provider without listening.
                  // We call the ViewModel method; UI stays "thin".
                  ref
                      .read(weatherVmProvider.notifier)
                      .searchCity(_cityController.text);
                },
                child: const Text('Search'),
              ),
            ),
            const SizedBox(height: 16),

            // AsyncValue UI pattern (slides): show loading/data/error
            Expanded(
              child: weatherAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => Center(child: Text('Error: $err')),
                data: (state) {
                  // No search yet:
                  if (state == null) {
                    return const Center(
                      child: Text('Enter a city and press Search.'),
                    );
                  }

                  final w = state.weather;

                  return ListView(
                    children: [
                      Card(
                        child: ListTile(
                          title: Text(w.city),
                          subtitle: Text(
                            'Temperature: ${w.temperatureC.toStringAsFixed(1)} °C',
                          ),
                        ),
                      ),
                      Card(
                        child: ListTile(
                          title: const Text('Wind'),
                          subtitle: Text(
                            '${w.windKph.toStringAsFixed(1)} km/h',
                          ),
                        ),
                      ),
                      Card(
                        child: ListTile(
                          title: const Text('OS Info (MethodChannel)'),
                          subtitle: Text(state.osInfo),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}