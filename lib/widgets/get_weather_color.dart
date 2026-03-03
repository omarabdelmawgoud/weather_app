import 'package:flutter/material.dart';

MaterialColor getWeatherColor(String? status) {
  String? dayStatus = status?.toLowerCase().trim();
  if (dayStatus == null) {
    return Colors.blue;
  }
  switch (dayStatus) {
    case 'sunny':
    case 'clear':
      return Colors.yellow;
    case 'partly cloudy':
    case 'cloudy':
    case 'overcast':
      return Colors.grey;
    case 'mist':
    case 'fog':
    case 'freezing fog':
      return Colors.blueGrey;
    case 'patchy rain possible':
    case 'patchy light rain':
    case 'light rain':
    case 'moderate rain':
    case 'heavy rain':
    case 'moderate rain at times':
    case 'heavy rain at times':
    case 'light rain shower':
    case 'moderate or heavy rain shower':
    case 'torrential rain shower':
      return Colors.blue;
    case 'patchy snow possible':
    case 'light snow':
    case 'moderate snow':
    case 'heavy snow':
    case 'patchy light snow':
    case 'patchy moderate snow':
    case 'patchy heavy snow':
    case 'light snow showers':
    case 'moderate or heavy snow showers':
      return Colors.cyan;
    case 'light sleet':
    case 'moderate or heavy sleet':
    case 'light sleet showers':
    case 'moderate or heavy sleet showers':
      return Colors.lightBlue;
    case 'thundery outbreaks possible':
    case 'patchy light rain with thunder':
    case 'moderate or heavy rain with thunder':
    case 'patchy light snow with thunder':
    case 'moderate or heavy snow with thunder':
      return Colors.deepPurple;
    case 'freezing drizzle':
    case 'heavy freezing drizzle':
    case 'light freezing rain':
    case 'moderate or heavy freezing rain':
      return Colors.teal;
    case 'blowing snow':
    case 'blizzard':
      return Colors.indigo;
    default:
      return Colors.grey;
  }
}
