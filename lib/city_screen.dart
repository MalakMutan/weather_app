import 'package:flutter/material.dart';

class CityScreen extends StatefulWidget {
  @override
  _CityScreenState createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  String cityName = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Enter City')),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              cityName = value;
            },
            decoration: InputDecoration(
              hintText: 'Enter city name',
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, cityName);
            },
            child: Text('Get Weather'),
          ),
        ],
      ),
    );
  }
}
