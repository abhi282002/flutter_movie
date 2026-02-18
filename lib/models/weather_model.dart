class WeatherModel {
  final Coord? coord;
  final List<Weather> weather;
  final MainWeather main;
  final Wind wind;
  final Sys sys;
  final String? name;
  final int visibility;
  final DateTime? date;

  WeatherModel({
    this.coord,
    required this.weather,
    required this.main,
    required this.wind,
    required this.sys,
    required this.name,
    required this.visibility,

    this.date,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      coord: json['coord'] != null ? Coord.fromJson(json['coord']) : null,
      weather: (json['weather'] as List)
          .map((e) => Weather.fromJson(e))
          .toList(),

      main: MainWeather.fromJson(json['main']),
      wind: Wind.fromJson(json['wind']),
      sys: Sys.fromJson(json['sys']),
      name: json['name'] != null ? json['name'] : null,
      visibility: json['visibility'],
      date: json['dt_txt'] != null ? DateTime.parse(json['dt_txt']) : null,
    );
  }
}

class Coord {
  final double lon;
  final double lat;

  Coord({required this.lon, required this.lat});

  factory Coord.fromJson(Map<String, dynamic> json) {
    return Coord(lon: json['lon'].toDouble(), lat: json['lat'].toDouble());
  }
}

class Weather {
  final int id;
  final String main;
  final String description;
  final String icon;

  Weather({
    required this.id,
    required this.main,
    required this.description,
    required this.icon,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      id: json['id'],
      main: json['main'],
      description: json['description'],
      icon: json['icon'],
    );
  }
}

class MainWeather {
  final double temp;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int pressure;
  final int humidity;
  final int seaLevel;
  final int grndLevel;

  MainWeather({
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.humidity,
    required this.seaLevel,
    required this.grndLevel,
  });

  factory MainWeather.fromJson(Map<String, dynamic> json) {
    return MainWeather(
      temp: json['temp'].toDouble(),
      feelsLike: json['feels_like'].toDouble(),
      tempMin: json['temp_min'].toDouble(),
      tempMax: json['temp_max'].toDouble(),
      pressure: json['pressure'],
      humidity: json['humidity'],
      seaLevel: json['sea_level'],
      grndLevel: json['grnd_level'],
    );
  }
}

class Wind {
  final double speed;
  final int deg;

  Wind({required this.speed, required this.deg});

  factory Wind.fromJson(Map<String, dynamic> json) {
    return Wind(speed: json['speed'].toDouble(), deg: json['deg']);
  }
}

class Sys {
  final String? country;
  final int? sunrise;
  final int? sunset;

  Sys({this.country, this.sunrise, this.sunset});

  factory Sys.fromJson(Map<String, dynamic> json) {
    return Sys(
      country: json['country'] != null ? json['country'] : null,
      sunrise: json['sunrise'] != null ? json['sunrise'] : null,
      sunset: json['sunset'] != null ? json['sunset'] : null,
    );
  }
}
