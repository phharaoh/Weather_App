import 'screens/home_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controller/weather_controller.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => WeatherController())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Weather App', home: HomeView());
  }
}

// void main() {
//   initWeather();
// }

// Future<void> initWeather() async {
//   try {
//     final Response res = await Dio().get(
//       'https://api.weatherapi.com/v1/current.json?key=d2209a70879f4d068b0152158252008&q=Zagazig&aqi=no',
//     );
//     print(res.data);
//   } catch (e) {
//     log(e.toString());
//   }
// }
