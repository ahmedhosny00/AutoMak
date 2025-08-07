import 'package:flutter/material.dart';
import 'package:automak/widget/brands.dart';
import 'package:automak/models/brand_model.dart';




class BrandListView extends StatelessWidget {
  const BrandListView({super.key});
  final List<BrandModel> brand = const [
    BrandModel(image: "assets/images/logos/bmw.png", name: "BMW"),
    BrandModel(image: "assets/images/logos/peugeot.png", name: "Peugeot"),
    BrandModel(image: "assets/images/logos/mercedes.png", name: "Mercedes"),
    BrandModel(image: "assets/images/logos/audi.png", name: "Audi"),
    BrandModel(image: "assets/images/logos/ferrari.png", name: "Ferrari"),
    BrandModel(image: "assets/images/logos/porsche.png", name: "Porsche"),
    BrandModel(image: "assets/images/logos/honda.png", name: "Honda"),
    BrandModel(image: "assets/images/logos/nissan.png", name: "Nissan"),
    BrandModel(image: "assets/images/logos/ford.png", name: "Ford"),
    BrandModel(image: "assets/images/logos/subaru.png", name: "Subaru"),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: brand.length,
        itemBuilder: (BuildContext context, int index) {
          return Brand(
            brand: brand[index],
          );
        },
      ),
    );
  }
}
