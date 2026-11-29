import 'package:flutter/material.dart';

class PlanetInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const PlanetInfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        '$label : $value',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}