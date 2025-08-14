import 'package:flutter/material.dart';
import 'city_screen.dart';
import 'weather.dart';

class LocationScreen extends StatefulWidget {
  @override
  _LocationScreenState createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  String cityName = 'No city selected';
  bool isLoading = false;
  String temperature = '';
  String weatherMessage = '';

  WeatherModel weather = WeatherModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Location Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Selected City: $cityName'),
            SizedBox(height: 10),
            Text(temperature.isNotEmpty ? 'Temperature: $temperature °C' : ''),
            SizedBox(height: 5),
            Text(weatherMessage),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                setState(() {
                  isLoading = true; // بدء التحميل وعرض الـ Spinner
                });

                final typedName = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CityScreen()),
                );

                if (typedName != null && typedName.isNotEmpty) {
                  setState(() {
                    cityName = typedName;
                    temperature = '';
                    weatherMessage = 'Loading...';
                  });
                  setState(() {
                    isLoading = false; // انتهاء التحميل وإخفاء الـ Spinner
                  });


                  var weatherData = await weather.getCityWeather(cityName);

                  if (weatherData != null) {
                    setState(() {
                      temperature = weatherData['main']['temp'].toString();
                      weatherMessage = weatherData['weather'][0]['description'];
                    });
                  } else {
                    setState(() {
                      weatherMessage = 'Unable to get data';
                    });
                  }
                }
              },
              child: Text('Choose City'),
            ),
          ],
        ),
      ),
    );
  }
}
