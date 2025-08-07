import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cuibit/get_weather_states.dart';
import 'package:weather_app/models/weatherServise.dart';
import 'package:weather_app/models/wethermodel.dart';

class get_weather_cubit extends Cubit<weather_states> {
  get_weather_cubit() : super(noweather());
  weathermodel? weathermodel_obj;
  getweaterFun({required String value}) async {
    try {
      weathermodel_obj = await wetherservuce().getWether(value);
      emit(weatherscucess(wethermodel: weathermodel_obj!));
    } catch (e) {
      emit(weatherfailure(
        message: e.toString(),
      ));
    }
  }
}
