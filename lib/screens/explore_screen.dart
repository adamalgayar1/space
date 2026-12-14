import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:space/screens/planet_details_screen.dart';
import 'package:space/theme/app_colors.dart';
import 'package:space/theme/app_images.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {

  int currentPlanet = 0;
  List planets = [
    {"name": "Earth",
      "title": "Earth: Our Blue Marble",
      "image": AppImages.earth2,
      "about": "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earths magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns",
      "distance": "149598026",
      "dayLength": "23.93",
      "orbitalPeriod": "1",
      "radius": "6371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surfaceArea": "5.10 × 10⁸"},

    {
      "name": "Mercury",
      "title": "Mercury: The Swift Planet",
      "image": AppImages.mercury,
      "about": "Mercury is the closest planet to the Sun and the smallest planet in the solar system. It has a rocky surface covered with craters similar to Earth's Moon. Because it is so close to the Sun, temperatures on Mercury vary dramatically between extreme heat during the day and freezing cold at night.",
      "distance": "57900000",
      "dayLength": "1407.6",
      "orbitalPeriod": "0.24",
      "radius": "2439.7",
      "mass": "3.30 × 10²³",
      "gravity": "3.7",
      "surfaceArea": "7.48 × 10⁷"
    },

    {
      "name": "Mars",
      "title": "Mars: The Red Planet",
      "image": AppImages.mars,
      "about": "Mars is often called the Red Planet because of the iron oxide, or rust, on its surface. It has the largest volcano and canyon in the solar system. Scientists believe Mars once had liquid water on its surface, making it one of the most studied planets in the search for past life.",
      "distance": "227900000",
      "dayLength": "24.6",
      "orbitalPeriod": "1.88",
      "radius": "3389.5",
      "mass": "6.42 × 10²³",
      "gravity": "3.71",
      "surfaceArea": "1.45 × 10⁸"
    },

    {
      "name": "Neptune",
      "title": "Neptune: The Windy Giant",
      "image": AppImages.neptune,
      "about": "Neptune is the farthest planet from the Sun and is known for having the strongest winds in the solar system. It is a deep blue ice giant with a dynamic atmosphere and several faint rings.",
      "distance": "4495000000",
      "dayLength": "16.1",
      "orbitalPeriod": "164.8",
      "radius": "24622",
      "mass": "1.02 × 10²⁶",
      "gravity": "11.15",
      "surfaceArea": "7.64 × 10⁹"
    },

    {
      "name": "Jupiter",
      "title": "Jupiter: The Gas Giant",
      "image": AppImages.jupiter,
      "about": "Jupiter is the largest planet in the solar system and is known for its massive Great Red Spot, a giant storm that has been raging for centuries. It is a gas giant composed mainly of hydrogen and helium and has dozens of moons, including the four large Galilean moons.",
      "distance": "778500000",
      "dayLength": "9.9",
      "orbitalPeriod": "11.86",
      "radius": "69911",
      "mass": "1.90 × 10²⁷",
      "gravity": "24.79",
      "surfaceArea": "6.14 × 10¹⁰"
    },

    {
      "name": "Saturn",
      "title": "Saturn: The Ringed Planet",
      "image": AppImages.saturn,
      "about": "Saturn is famous for its beautiful ring system made of ice and rock particles. It is the second-largest planet in the solar system and, like Jupiter, is a gas giant composed mostly of hydrogen and helium.",
      "distance": "1434000000",
      "dayLength": "10.7",
      "orbitalPeriod": "29.46",
      "radius": "58232",
      "mass": "5.68 × 10²⁶",
      "gravity": "10.44",
      "surfaceArea": "4.27 × 10¹⁰"
    },

    {
      "name": "Uranus",
      "title": "Uranus: The Sideways Planet",
      "image": AppImages.uranus,
      "about": "Uranus is an ice giant known for rotating on its side, likely due to a massive collision in the past. Its blue color comes from methane gas in its atmosphere, which absorbs red light and reflects blue.",
      "distance": "2871000000",
      "dayLength": "17.2",
      "orbitalPeriod": "84",
      "radius": "25362",
      "mass": "8.68 × 10²⁵",
      "gravity": "8.69",
      "surfaceArea": "8.08 × 10⁹"
    },

    {
      "name": "Venus",
      "title": "Venus: Earth's Toxic Twin",
      "image": AppImages.venus,
      "about": "Venus is the second planet from the Sun and is similar in size to Earth, which is why it is often called Earth's twin. However, Venus has an extremely thick atmosphere made mostly of carbon dioxide, creating a runaway greenhouse effect that makes it the hottest planet in the solar system.",
      "distance": "108200000",
      "dayLength": "5832.5",
      "orbitalPeriod": "0.62",
      "radius": "6051.8",
      "mass": "4.87 × 10²⁴",
      "gravity": "8.87",
      "surfaceArea": "4.60 × 10⁸"
    }

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Column(
            children: [
              Image.asset(AppImages.hederImage),
              Align(
                alignment: Alignment.center,
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 500),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: Image.asset(height: 430,width: 430,
                    planets[currentPlanet]["image"],
                    key: ValueKey(planets[currentPlanet]["image"]),
                  ),
                )
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Container(
                      height: 43,
                      width: 43,
                      decoration: BoxDecoration(
                        color: Color(0xffEE403D),
                        borderRadius: BorderRadius.circular(35),
                      ),
                      child: IconButton(onPressed: () {
                        setState(() {
                          if (currentPlanet > 0) {
                            currentPlanet--;
                          }
                        });
                      }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
                    ),
                    Spacer(),
                    Text(
                      planets [currentPlanet]['name'],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Container(
                      height: 43,
                      width: 43,
                      decoration: BoxDecoration(
                        color: Color(0xffEE403D),
                        borderRadius: BorderRadius.circular(35),
                      ),
                      child: IconButton(onPressed: () {
                        setState(() {
                          if (currentPlanet < planets.length - 1) {
                            currentPlanet++;
                          }
                        });
                      }, icon: Icon(Icons.arrow_forward, color: Colors.white,)),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 45),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                    height: 60,
                    width: 390,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PlanetDetailsScreen(
                              planet: planets[currentPlanet],
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffEE403D),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Explore ${planets[currentPlanet]['name']}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacer(),
                          SvgPicture.asset(AppImages.arrow),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
