import 'package:flutter/material.dart';
import 'package:automak/views/brand_list_view.dart';
import 'package:automak/widget/appbar_icon.dart';
import 'package:automak/widget/titles_catigory.dart';
import 'package:automak/widget/custom_carousel_slider.dart';
import 'package:automak/models/title_model.dart';
import 'package:automak/widget/cars_card.dart';




class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Column(
            children: [
              //AppBar
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              const AppBarIcon(
                icon: Icons.search,
                hint: "Search",
              ),
              // Container(
              //   height: 50,
              //   width: 50,
              //   decoration: const BoxDecoration(
              //     borderRadius: BorderRadius.all(Radius.circular(20)),
              //     image: DecorationImage(
              //       fit: BoxFit.fill,
              //       image: NetworkImage(
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJVjOa-SD-3llDqMdxnJthDWClWfnJCddh6eLsG9-kxFwMH0tlDc54D0-KkA1q3uew91c&usqp=CAU",
              //       ),
              //     ),
              //   ),
              // ),
              //   ],
              // ),
              const SizedBox(
                height: 8,
              ),
              const TitleCatigory(
                titles: TitleModel(
                    mainTitle: "Recommended", titleBottom: "View All"),
              ),
              const SizedBox(
                height: 8,
              ),
              const CustomCarouselSlider(),
              // const SizedBox(
              //   height: 8,
              // ),
              const TitleCatigory(
                titles:
                    TitleModel(mainTitle: "Brands", titleBottom: "View All"),
              ),
              // const SizedBox(
              //   height: 8,
              // ),
              const BrandListView(),
              const SizedBox(
                height: 8,
              ),
              const TitleCatigory(
                titles: TitleModel(mainTitle: "Cars", titleBottom: "View All"),
              ),
              Car(),
              const SizedBox(
                height: 16,
              ),
              Car(),
              const SizedBox(
                height: 16,
              ),
              Car(),
              const SizedBox(
                height: 16,
              ),
              Car(),
              const SizedBox(
                height: 16,
              ),
              Car(),
              const SizedBox(
                height: 16,
              ),
              Car(),
            ],
          ),
        ),
      ),
    );
  }
}
