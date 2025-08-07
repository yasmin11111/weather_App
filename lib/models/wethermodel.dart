class weathermodel {
  String city;
  String date;
  double temperature;
  String description;

  String imge;
  double max;
  double min;
  weathermodel({
    required this.city,
    required this.date,
    required this.temperature,
    required this.description,
    required this.imge,
    required this.max,
    required this.min,
  });
  factory weathermodel.fromJson(json) {
    return weathermodel(
        city: json['location']['name'] ?? '',
        date: json['current']['last_updated'] ?? '',
        temperature: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
        description: json['forecast']['forecastday'][0]['day']['condition']
                ['text'] ??
            '',
        imge: json['current']['condition']['icon'] ?? '',
        max: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
        min: json['forecast']['forecastday'][0]['day']['mintemp_c']);
  }
}
