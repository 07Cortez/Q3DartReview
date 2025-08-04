void main() {
  double celsius = 25.0;
  double fahrenheit = 100.0;

  print('--- Temperature Converter ---');

  double fahrenheitResult = cToF(celsius);
  print('${celsius}°C = ${fahrenheitResult.toStringAsFixed(1)}°F');
  double celsiusResult = fToC(fahrenheit);
  print('${fahrenheit}°F = ${celsiusResult.toStringAsFixed(1)}°C');

  describeWeather(celsius);
  describeWeather(celsiusResult);
}

double cToF(double celsius) {
  return (celsius * 9 / 5) + 32;
}
double fToC(double fahrenheit) {
  return (fahrenheit - 32) * 5 / 9;
}

void describeWeather(double celsius) {
  String description;
  String activity;

  if (celsius > 25.0) {
    description = 'Extremely hot';
    activity = 'Avoid outdoor activities during peak hours!';
  } else if (celsius < 37.8) {
    description = 'Warm and pleasant';
    activity = 'Great weather for outdoor activities!';
  } else {
    description = '';
    activity = '';
  }

  print('${celsius.toStringAsFixed(1)}°C: $description - $activity');
}
