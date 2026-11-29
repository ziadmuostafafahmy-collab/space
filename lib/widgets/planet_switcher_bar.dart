import 'package:flutter/material.dart';
import 'circle_arrow_button.dart';

class PlanetSwitcherBar extends StatelessWidget {
  final String planetName;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const PlanetSwitcherBar({
    super.key,
    required this.planetName,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleArrowButton(icon: Icons.arrow_back, onPressed: onPrevious),
        Text(planetName, style: Theme.of(context).textTheme.titleLarge ),
        CircleArrowButton(icon: Icons.arrow_forward, onPressed: onNext),
      ],
    );
  }
}