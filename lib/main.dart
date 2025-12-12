import 'package:flutter/material.dart';
import 'package:obhavo/viewmodels/weather_viewmodel.dart';
import 'package:obhavo/views/weather_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherViewModel()..fetchWeatherByCurrentLocation(),
      child: MaterialApp(
        title: 'Obhavo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Arial'),
        home: const WeatherScreen(),
      ),
    );
  }
}
