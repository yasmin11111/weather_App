import 'package:dio/dio.dart';
import 'package:weather_app/models/wethermodel.dart';

class wetherservuce {
  final String baseUrl = "https://api.weatherapi.com/v1";
  //ده جزء ثابت ف كلههههبيتغير بس اسم ميثود والكى والكويروز
  final String apiKey = "d77728242aa347e6b94215653232209";
  Future<weathermodel> getWether(String city) async {
    try {
      Response response = await Dio()
          .get('$baseUrl/forecast.json?key=${apiKey}&q=$city&days=1');

      weathermodel weather = weathermodel.fromJson(response.data);
      return weather;
      // dio eception بتهندل الايرورو وتعرف حاله وحدها وتعرف ترجع الايرور اللى بيرجع
    } on DioException catch (e) {
      var errormessege = e.response?.data['error']['message'] ??
          " An error occurred during the request.";
      throw Exception(errormessege);
    } catch (e) {
      // هنا بنهندل اى ايرور تانى غير اللى جايه من الديو
      throw Exception("An unexpected error occurred: ${e.toString()}");
    }
  }
}
