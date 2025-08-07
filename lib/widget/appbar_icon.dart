import 'package:automak/constants.dart';
import 'package:flutter/material.dart';

class AppBarIcon extends StatelessWidget {
  final IconData icon;
  final String hint;
  const AppBarIcon({super.key, required this.icon, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: const BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.all(Radius.circular(18)),
        color: sacndaryColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
            width: 20,
          ),
          Icon(
            icon,
            color: primaryColor,
          ),
          const SizedBox(
            width: 8,
          ),
          Flexible(
            child: TextField(
              decoration:
                  InputDecoration(hintText: hint, border: InputBorder.none),
            ),
          ),
        ],
      ),
    );
  }
}
