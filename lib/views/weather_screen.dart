import 'package:flutter/material.dart';
import 'package:obhavo/viewmodels/weather_viewmodel.dart';
import 'package:obhavo/widgets/weather_content.dart';
import 'package:provider/provider.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<WeatherViewModel>(context);
    final searchController = TextEditingController();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              viewModel.getBackgroundColor(),
              viewModel.getBackgroundColor(),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Qidiruv qismi
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey, width: 2),
                        ),
                        child: TextField(
                          controller: searchController,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Shahar nomini kiriting...',
                            hintStyle: TextStyle(color: Colors.white70),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                          ),
                          onSubmitted: (value) {
                            if (value.isNotEmpty) {
                              viewModel.fetchWeatherByCity(value);
                              searchController.clear();
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.grey, width: 2),
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.search,
                          color: Colors.grey,
                          size: 28,
                        ),
                        onPressed: () {
                          if (searchController.text.isNotEmpty) {
                            viewModel.fetchWeatherByCity(searchController.text);
                            searchController.clear();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Kontent
              Expanded(
                child: viewModel.isLoading
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.grey,
                              ),
                              strokeWidth: 3,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Yuklanmoqda...',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      )
                    : viewModel.error != null
                    ? Center(
                        child: Container(
                          margin: const EdgeInsets.all(16),
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            viewModel.error!,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : viewModel.weather != null
                    ? WeatherContent(weather: viewModel.weather!)
                    : const SizedBox(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
