import 'package:flutter/material.dart';
import 'package:automak/constants.dart';


class Car extends StatelessWidget {
  Car({super.key});
  final List<String> imgList = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCj7J_3Tx2A_yJQP2NZD-UjXr7VMo-y_y0mw&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYRz6vjJxEnn3_5QhO6KWjht9H4wwLtA9olw&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCj7J_3Tx2A_yJQP2NZD-UjXr7VMo-y_y0mw&usqp=CAU',
    'https://img.freepik.com/free-photo/sports-car-driving-asphalt-road-night-generative-ai_188544-8052.jpg'
  ];
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20), color: sacndaryColor),
          width: double.infinity,
          child: Row(
            children: [
              Container(
                height: 125,
                width: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    fit: BoxFit.contain,
                    image:
                        AssetImage("assets/images/car_image/pngwing.com.png"),
                  ),
                ),
              ),
              const SizedBox(
                width: 30,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Marcids",
                    style: TextStyle(fontSize: 28),
                  ),
                  const Text(
                    "FX512 Ultra 2024",
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: primaryColor),
                    padding: const EdgeInsets.all(5.0),
                    child: const Text(
                      "\$150000",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ]);
  }
}
