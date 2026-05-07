import 'package:flutter/material.dart';
import 'weather_service.dart';
import 'package:flutter/material.dart';

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  final WeatherService service = WeatherService();
  final TextEditingController controller = TextEditingController();

  Future<Map<String, dynamic>>? weatherFuture;

  @override
  void initState() {
    super.initState();
    weatherFuture = service.getWeather('Almaty');
  }

  void search() {
    setState(() {
      weatherFuture = service.getWeather(controller.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // 🔍 Поиск
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'Введите город',
                  suffixIcon: IconButton(
                    icon: Icon(Icons.search),
                    onPressed: search,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 🌤️ Погода
              Expanded(
                child: FutureBuilder(
                  future: weatherFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(child: Text(snapshot.error.toString()));
                    }

                    final data = snapshot.data as Map<String, dynamic>;
                    if (data == null) {
                      return const Center(child: Text("No data"));
                    }

                    final temp = data['main']['temp'];
                    final city = data['name'];
                    final description = data['weather'][0]['main'];

                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(city, style: const TextStyle(fontSize: 30)),
                          Text('$temp°C', style: const TextStyle(fontSize: 40)),
                          Text(
                            description,
                            style: const TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
