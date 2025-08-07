// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:weather_app/views/search.dart';

class NoWeatherApp extends StatelessWidget {
  const NoWeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Search(),
                    ));
              },
              icon: Icon(Icons.search, size: 30, color: Colors.black))
        ],
        title: Text("No Weather",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
      body: Center(
          child: Image.asset(
        "assets/images/Search icon sign symbol design.jpg",
        width: 150,
      )),
    );
  }
}
