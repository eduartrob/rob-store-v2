import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'di/app_module.dart';
import 'features/presentation/pages/home_view.dart'; 
import 'features/presentation/providers/weather_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<WeatherNotifier>(
      create: (_) => AppModule().weatherNotifier,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Weather App',
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
        ),
        home: WeatherPage(),
      ),
    );
  }
}