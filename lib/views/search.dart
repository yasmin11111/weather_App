// ignore_for_file: prefer_const_constructors

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cuibit/get_weather_cubit.dart';
import 'package:weather_app/models/weatherServise.dart';
import 'package:weather_app/models/wethermodel.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Weather",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: 15.0), // Add padding to the TextField(8.0),
        child: Center(
          child: TextField(
            onSubmitted: (value) async {
              // globalW = await wetherservuce().getWether(value);
              var getWeatherCubit = BlocProvider.of<get_weather_cubit>;
              getWeatherCubit(context).getweaterFun(value: value);
              Navigator.pop(context);
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(25.0),
              suffix: IconButton(
                icon: Icon(Icons.search, color: Theme.of(context).primaryColor),
                onPressed: () {},
              ),
              labelText: "Search",
              labelStyle: TextStyle(
                  fontSize: 18,
                  // color: Colors.amber,
                  fontWeight: FontWeight.bold),
              hintText: "Enter city name",
              hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                // borderSide: BorderSide(color: Colors.amber, width: 2.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                // borderSide: BorderSide(color: Colors.amber, width: 2.0),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// weathermodel? globalW;
// لانو الاول هيكون لسه موصلتش داتا ف لازم اخلي نل
