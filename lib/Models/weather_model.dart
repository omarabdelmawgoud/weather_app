class WeatherModel {
  final String cityName;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final String status;
  final DateTime date;
  final String? image;

  WeatherModel({
    required this.cityName,
    this.image,
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.temp,
    required this.status,
  });
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['location']["name"],
      image: json["forecast"]["forecastday"][0]['day']['condition']['icon'],
      date: DateTime.parse(json["current"]["last_updated"]),
      maxTemp: json["forecast"]["forecastday"][0]["day"]["maxtemp_c"],
      minTemp: json["forecast"]["forecastday"][0]["day"]["mintemp_c"],
      temp: json["forecast"]["forecastday"][0]["day"]['avgtemp_c'],
      status: json["forecast"]["forecastday"][0]["day"]["condition"]["text"],
    );
  }

    static List<WeatherModel> getForecastFromJson(Map<String, dynamic> json) {
    final List days = json['forecast']['forecastday'];
    List<WeatherModel> forecast = [];

    for (var day in days) {
      forecast.add(
        WeatherModel(
          cityName: json['location']['name'],
          date: DateTime.parse(day['date']),
          temp: day['day']['avgtemp_c'].toDouble(),
          maxTemp: day['day']['maxtemp_c'].toDouble(),
          minTemp: day['day']['mintemp_c'].toDouble(),
          status: day['day']['condition']['text'],
          image: day['day']['condition']['icon'],
        ),
      );
    }

    return forecast;
  }
}
