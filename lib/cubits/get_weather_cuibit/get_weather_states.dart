import 'package:weather_app/models/wethermodel.dart';

class weather_states {}

class noweather extends weather_states {}

class weatherfailure extends weather_states {
  final String message;
  weatherfailure({required this.message});
}

class weatherscucess extends weather_states {
  weathermodel wethermodel;
  weatherscucess({required this.wethermodel});
}
