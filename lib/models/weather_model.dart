class WeatherModel {
 final String description;
 final double temp;
 final double temp_min;
 final double temp_max;
 final double sunrise;
 final double sunset;
 final int id;

  WeatherModel( {required this.id,required this.description, required this.temp, required this.temp_min, required this.temp_max, required this.sunrise, required this.sunset});
 factory WeatherModel.fromJson(Map<String,dynamic>map){
  return WeatherModel(id: map['weather'][0]['id'],description: map['weather'][0]['description'], temp: map['main']['temp'], temp_min: map['main']['temp_min'], temp_max: map['main']['temp_max'], sunrise: map['sys']['sunrise'], sunset: map['sys']['sunset']);
 }
}