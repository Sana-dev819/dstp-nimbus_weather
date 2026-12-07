
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color backgroundColor = Color(0xFFF3F6FF);
  static const Color primaryColor = Color(0xFF4779F5);
  static const Color darkColor = Color(0xFF14264A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Top Navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 19,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {},
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: darkColor,
                      ),
                    ),
                  ),

                  CircleAvatar(
                    radius: 19,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {},
                      icon: const Icon(
                        Icons.favorite_border,
                        size: 20,
                        color: darkColor,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Weather Main Card
              _weatherCard(),

              const SizedBox(height: 12),

              // Weather Information
              Row(
                children: [
                  Expanded(
                    child: _weatherInfo(
                      Icons.water_drop_outlined,
                      'Humidity',
                      '64%',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _weatherInfo(
                      Icons.air,
                      'Wind',
                      '14 km/h',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _weatherInfo(
                      Icons.wb_sunny_outlined,
                      'UV Index',
                      '6',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Forecast Section
              _forecastCard(),

              const SizedBox(height: 14),

              // Things To Do
              const Text(
                'Things to do',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: darkColor,
                ),
              ),

              const SizedBox(height: 10),

              _placeCard(
                Icons.wb_sunny_outlined,
                'Clifton Beach',
                'Beach',
              ),

              const SizedBox(height: 8),

              _placeCard(
                Icons.account_balance,
                'Mohatta Palace',
                'Museum',
              ),

              const SizedBox(height: 8),

              _placeCard(
                Icons.account_balance,
                'Quaid-e-Azam Mausoleum',
                'Landmark',
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  // Weather Main Card
  Widget _weatherCard() {
    return Container(
      width: double.infinity,
      height: 164,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF6091FF),
            Color(0xFF2858E8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.location_on,
                color: Colors.white70,
                size: 12,
              ),
              SizedBox(width: 3),
              Text(
                'Pakistan · Asia',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                ),
              ),
            ],
          ),

          const Text(
            'Karachi',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const Spacer(),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '28°',
                      style: TextStyle(
                        fontSize: 43,
                        height: 1,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Partly cloudy · Feels like 29°',
                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(right: 5),
                child: Icon(
                  Icons.cloud_queue,
                  size: 43,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Weather Information Card
  Widget _weatherInfo(
    IconData icon,
    String title,
    String value,
  ) {
    return Container(
      height: 55,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: primaryColor,
                size: 12,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Color(0xFF68758E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: darkColor,
            ),
          ),
        ],
      ),
    );
  }

  // 5 Day Forecast
  Widget _forecastCard() {
    final List<Map<String, dynamic>> forecast = [
      {
        'day': 'Tue',
        'icon': Icons.wb_sunny,
        'temp': '29°',
        'color': Colors.orange,
      },
      {
        'day': 'Wed',
        'icon': Icons.wb_sunny,
        'temp': '30°',
        'color': Colors.orange,
      },
      {
        'day': 'Thu',
        'icon': Icons.wb_sunny,
        'temp': '31°',
        'color': Colors.orange,
      },
      {
        'day': 'Fri',
        'icon': Icons.cloud_outlined,
        'temp': '28°',
        'color': Colors.blueGrey,
      },
      {
        'day': 'Sat',
        'icon': Icons.umbrella_outlined,
        'temp': '26°',
        'color': Colors.blue,
      },
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '5-day forecast',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: darkColor,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: forecast.map((item) {
              return Column(
                children: [
                  Text(
                    item['day'],
                    style: const TextStyle(
                      fontSize: 9,
                      color: Colors.blueGrey,
                    ),
                  ),

                  const SizedBox(height: 7),

                  Icon(
                    item['icon'],
                    color: item['color'],
                    size: 18,
                  ),

                  const SizedBox(height: 6),

                  Text(
                    item['temp'],
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: darkColor,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // Things To Do Place Card
  Widget _placeCard(
    IconData icon,
    String name,
    String category,
  ) {
    return Container(
      height: 39,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        children: [
          Container(
            height: 25,
            width: 25,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF0FF),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(
              icon,
              size: 15,
              color: primaryColor,
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: darkColor,
              ),
            ),
          ),

          Text(
            category,
            style: const TextStyle(
              fontSize: 8,
              color: Colors.blueGrey,
            ),
          ),
        ],
      ),
    );
  }
}
