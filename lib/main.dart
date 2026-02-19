import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            backgroundColor: Colors.red,
            appBar: AppBar(
                elevation: 0,
                title: const Text(
                  'Weather Forecast',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                centerTitle: true,
                backgroundColor: Colors.transparent),
            body: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _search(),
                  const SizedBox(
                    height: 40,
                  ),
                  _heroText(),
                  const SizedBox(
                    height: 40,
                  ),
                  _gradus(),
                   const SizedBox(
                    height: 40,
                  ),
                  _extraWeatherStats(),
                   const SizedBox(
                    height: 40,
                  ),
                  _bottomForecast()
                ],
              ),
            )));
  }
}

Widget _search() {
  return const Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Icon(
        Icons.search,
        color: Colors.white,
        size: 30,
      ),
      SizedBox(
        width: 10,
      ),
      Text(
        'Enter City Name',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
        ),
      )
    ],
  );
}

Widget _heroText() {
  return const Column(
    children: [
      Text(
        'Tashkent Oblast, UZ',
        style: TextStyle(
          color: Colors.white,
          fontSize: 33,
        ),
      ),
      Text(
        'Thursday, Feb 19, 2026',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
        ),
      )
    ],
  );
}

Widget _gradus() {
  return const Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        Icons.sunny,
        color: Colors.white,
        size: 100,
      ),
      SizedBox(
        width: 10,
      ),
      Column(
        children: [
          Text(
            '14°F',
            style: TextStyle(color: Colors.white, fontSize: 60, height: 1.0),
          ),
          Text(
            'LIGHT SNOW',
            style: TextStyle(color: Colors.white, fontSize: 20, height: 1.0),
          )
        ],
      )
    ],
  );
}

Widget _extraWeatherStats() {
  return Wrap(
    alignment: WrapAlignment.center,
    spacing: 40.0,
    runSpacing: 20.0,
    children: [
      _itemStat(Icons.ac_unit, '5', 'km/hr'),
      _itemStat(Icons.ac_unit, '3', '%'),
      _itemStat(Icons.ac_unit, '20', '%'),
    ],
  );
}

Widget _itemStat(IconData icon, String value, String unit) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, color: Colors.white, size: 30),
      const SizedBox(height: 5),
      Text(
        value,
        style: const TextStyle(color: Colors.white, fontSize: 20),
      ),
      Text(
        unit,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
    ],
  );
}


Widget _bottomForecast() {
  return Column(
    children: [
      const Text(
        '7-DAY WEATHER FORECAST',
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
      const SizedBox(height: 20),
      SizedBox(
        height: 110,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            _forecastCard('Friday', '6 °F', Icons.sunny),
            _forecastCard('Saturday', '5 °F', Icons.sunny),
            _forecastCard('Sunday', '22 °F', Icons.cloud),
            _forecastCard('Monday', '10 °F', Icons.ac_unit),
          ],
        ),
      ),
    ],
  );
}

Widget _forecastCard(String day, String temp, IconData icon) {
  return Container(
    width: 160, 
    margin:
        const EdgeInsets.symmetric(horizontal: 8), 
    decoration: BoxDecoration(
      color:
          Colors.white.withOpacity(0.3), 
      borderRadius: BorderRadius.circular(5),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(day, style: const TextStyle(color: Colors.white, fontSize: 22)),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(temp,
                style: const TextStyle(color: Colors.white, fontSize: 25)),
            const SizedBox(width: 10),
            Icon(icon, color: Colors.white, size: 30),
          ],
        ),
      ],
    ),
  );
}
