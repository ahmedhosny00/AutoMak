import 'package:flutter/material.dart';
import 'package:automak/constants.dart';
import 'package:automak/models/title_model.dart';

class TitleCatigory extends StatelessWidget {
  final TitleModel titles;
  const TitleCatigory({super.key, required this.titles});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          titles.mainTitle,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            titles.titleBottom,
            style: const TextStyle(color: primaryColor),
          ),
        ),
      ],
    );
  }
}
