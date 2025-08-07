// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cuibit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cuibit/get_weather_states.dart';
import 'package:weather_app/views/NoWeatherApp.dart';
import 'package:weather_app/views/result.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BlocBuilder<get_weather_cubit, weather_states>(
      builder: (context, state) {
        if (state is noweather) {
          return NoWeatherApp();
        } else if (state is weatherscucess) {
          return Result_Weather(
              wethermodelo: state
                  .wethermodel); // Assuming Result_Weather is the widget to show weather results
        } else {
          return Center(
            child: Text(
              "Failed to fetch weather data",
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
          );
        }
        // return Search();
      },
    ));
  }
}
