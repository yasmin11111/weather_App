import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cuibit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cuibit/get_weather_states.dart';
import 'package:weather_app/views/Home.dart';

void main(List<String> args) {
  runApp(weather_app());
}

class weather_app extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get_weather_cubit(),
      // كريات بتقولى لما توصلى ال child هبدء اجهزلك الكيوبت
      child: Builder(builder: (context) {
        return BlocBuilder<get_weather_cubit, weather_states>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                  appBarTheme: AppBarTheme(
                backgroundColor: getWeatherColorByDay(
                    //كونتكست هنا دى بتحدد نقطه واقفه فيها او عنوانى علشان تطلع للترى بدها لفوق وتدور ع كيوبت
                    BlocProvider.of<get_weather_cubit>(context)
                        .weathermodel_obj
                        ?.description),
              )),
              debugShowCheckedModeBanner: false,
              home: Home(),
            );
          },
        );
      }),
    );
  }
}

MaterialColor getWeatherColorByDay(String? day) {
  if (day == null) {
    return Colors.blue;
  } else {
    switch (day.toLowerCase()) {
      case 'sunny':
      case 'clear':
        return Colors.orange;

      case 'partly cloudy':
        return Colors.blueGrey;

      case 'cloudy':
      case 'overcast':
        return Colors.grey;

      case 'mist':
      case 'fog':
      case 'freezing fog':
        return Colors.brown;

      case 'patchy rain possible':
      case 'light rain':
      case 'moderate rain':
      case 'heavy rain':
      case 'patchy light rain':
      case 'light rain shower':
      case 'moderate or heavy rain shower':
      case 'torrential rain shower':
      case 'patchy light rain with thunder':
      case 'moderate or heavy rain with thunder':
        return Colors.blue;

      case 'patchy snow possible':
      case 'light snow':
      case 'moderate snow':
      case 'heavy snow':
      case 'patchy light snow':
      case 'light snow showers':
      case 'moderate or heavy snow showers':
      case 'patchy heavy snow':
      case 'patchy light snow with thunder':
      case 'moderate or heavy snow with thunder':
        return Colors.cyan;

      case 'thundery outbreaks possible':
      case 'ice pellets':
      case 'light showers of ice pellets':
      case 'moderate or heavy showers of ice pellets':
        return Colors.deepPurple;

      default:
        return Colors.blue;
    }
  }
}
