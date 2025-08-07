import 'package:flutter/material.dart';
import 'package:automak/constants.dart';


class CustomCarouselSlider extends StatefulWidget {
  const CustomCarouselSlider({
    super.key,
  });

  @override
  State<CustomCarouselSlider> createState() => _CustomCarouselSlider();
}

class _CustomCarouselSlider extends State<CustomCarouselSlider> {
  int _currentSlider = 0;
  final List<String> imgList = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCj7J_3Tx2A_yJQP2NZD-UjXr7VMo-y_y0mw&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYRz6vjJxEnn3_5QhO6KWjht9H4wwLtA9olw&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCj7J_3Tx2A_yJQP2NZD-UjXr7VMo-y_y0mw&usqp=CAU',
    'https://img.freepik.com/free-photo/sports-car-driving-asphalt-road-night-generative-ai_188544-8052.jpg'
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            SizedBox(
              height: 180,
              width: double.infinity,
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    _currentSlider = value;
                  });
                },
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(
                          fit: BoxFit.fill,
                          image: NetworkImage(imgList[index]),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                4,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(right: 3),
                  height: 10,
                  width: _currentSlider == index ? 20 : 10,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: _currentSlider == index
                        ? primaryColor
                        : Colors.transparent,
                    border: Border.all(color: primaryColor),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
