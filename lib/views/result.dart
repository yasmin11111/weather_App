// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/models/wethermodel.dart';
import 'package:weather_app/views/search.dart';

class Result_Weather extends StatelessWidget {
  weathermodel wethermodelo;
  Result_Weather({required this.wethermodelo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => Search()));
              },
              icon: Icon(Icons.search,
                  size: 30, color: Theme.of(context).primaryColor))
        ],
        title: Text("Weather Result",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              getWeatherColorByDay(wethermodelo.description)[100]!,

              // هنا بجي درجه من الماب المختلفه +باكدله انو فيها قيمه
              getWeatherColorByDay(wethermodelo.description)[200]!,
              getWeatherColorByDay(wethermodelo.description)[800]!,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(wethermodelo.city,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('Last Updated: ${wethermodelo.date}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.network(
                    "https:${wethermodelo.imge}" ?? "",
                    width: 100,
                    height: 100,
                  ),
                  Text(
                    "${(wethermodelo.temperature).round()}°C",
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Column(
                children: [
                  Text("Max: ${wethermodelo.max.toInt()}°C",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
                  SizedBox(height: 10),
                  Text("Min: ${wethermodelo.min.toInt()}°C",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
                ],
              ),
              Text(wethermodelo.description,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

dat(String t) {
  return DateTime.parse(t);
}
