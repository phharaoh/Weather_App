import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/weather_controller.dart';
import 'package:weather_app/screens/widgets/item_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await context.read<WeatherController>().initWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //! Changed UI
      backgroundColor:
          Provider.of<WeatherController>(
                    context,
                    listen: false,
                  ).location?.condition ==
                  'Sunny' ||
              Provider.of<WeatherController>(
                    context,
                    listen: false,
                  ).location?.condition ==
                  'Clear'
          ? Colors.blue[50]
          : const Color.fromARGB(255, 60, 159, 230),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //! Search Bar
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search city...',
                    prefixIcon: Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              //! Weather Container
              Expanded(
                child: Consumer<WeatherController>(
                  builder: (context, weather, _) {
                    return Center(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24.0,
                          vertical: 32.0,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withAlpha(30),
                              blurRadius: 16,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            //! Country Name
                            Text(
                              weather.location?.country ?? 'City',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[900],
                              ),
                            ),
                            SizedBox(height: 16),
                            //! Gouvernment Name
                            Text(
                              weather.location?.region ?? 'City',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[700],
                              ),
                            ),

                            SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  weather.location?.condition == 'Sunny' ||
                                          weather.location?.condition == 'Clear'
                                      ? Icons.wb_sunny
                                      : Icons.cloud,
                                  size: 64,
                                  color:
                                      weather.location?.condition == 'Sunny' ||
                                          weather.location?.condition == 'Clear'
                                      ? Colors.orange
                                      : Colors.blueGrey,
                                ),
                                SizedBox(width: 16),
                                //! City name
                                Text(
                                  weather.location?.name ?? '',
                                  style: TextStyle(
                                    fontSize: 56,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.blue[900],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            //! Condition
                            Text(
                              weather.location?.condition ?? 'Sunny',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.blueGrey,
                              ),
                            ),
                            SizedBox(height: 32),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                LocationItem(
                                  icon: Icons.wb_sunny,
                                  txt: weather.location?.temp.toString() ?? '',
                                ),
                                LocationItem(
                                  icon: Icons.location_on,
                                  txt: weather.location?.lon.toString() ?? '',
                                ),
                                LocationItem(
                                  icon: Icons.location_on_outlined,
                                  txt: weather.location?.lat.toString() ?? '',
                                ),
                              ],
                            ),
                          ],
                        ),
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
