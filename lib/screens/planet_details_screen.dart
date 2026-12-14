import 'package:flutter/material.dart';
import 'package:space/theme/app_colors.dart';
import 'package:space/theme/app_images.dart';

class PlanetDetailsScreen extends StatefulWidget {
  final Map planet;
  const PlanetDetailsScreen({super.key, required this.planet});

  @override
  State<PlanetDetailsScreen> createState() => _PlanetDetailsScreenState();
}

class _PlanetDetailsScreenState extends State<PlanetDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          Image.asset(AppImages.rectangle1),
          Image.asset(AppImages.rectangle2),
          SafeArea(
            child: ListView(
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Container(
                            height: 43,
                            width: 43,
                            decoration: BoxDecoration(
                              color: Color(0xffEE403D),
                              borderRadius: BorderRadius.circular(35),
                            ),
                            child: IconButton( onPressed: () {
                              Navigator.pop(context);
                            }, icon: Icon(Icons.arrow_back), color: Colors.white,),
                          ),
                        ),
                        Center(
                          child: Text(widget.planet['name'],style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top:  39),
                            child: Text(widget.planet['title'],style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Image.asset(widget.planet['image'],height: 343,width: 343,),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('About',style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Text(widget.planet['about'],style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 15, left: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Distance from Sun (km): ${widget.planet['distance']}',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Length of Day (hours): ${widget.planet['dayLength']}',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Orbital Period (Earth years) : ${widget.planet['orbitalPeriod']}',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Radius (km) : ${widget.planet['radius']}',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Mass (kg) : ${widget.planet['mass']}',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Gravity (m/s²) : ${widget.planet['gravity']}',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Surface Area (km²) : ${widget.planet['surfaceArea']}',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
