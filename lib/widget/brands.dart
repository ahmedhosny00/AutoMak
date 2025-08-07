import 'package:flutter/material.dart';
import 'package:automak/models/brand_model.dart';
import 'package:automak/constants.dart';

class Brand extends StatelessWidget {
  const Brand({super.key, required this.brand});
  final BrandModel brand;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Container(
        height: 90,
        width: 80,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          color: sacndaryColor,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              height: 50,
              width: 50,
              child: Image.asset(
                brand.image,
              ),
            ),
            Text(
              brand.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
