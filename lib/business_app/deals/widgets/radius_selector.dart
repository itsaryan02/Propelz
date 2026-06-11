// lib/business_app/deals/widgets/radius_selector.dart
import 'package:flutter/material.dart';

class RadiusSelector extends StatelessWidget {
  final double currentValue;
  final Function(double val) onChanged;

  const RadiusSelector({
    super.key,
    required this.currentValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Proximity Distribution Matrix",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              "${currentValue.toStringAsFixed(1)} km",
              style: const TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Slider(
          value: currentValue,
          min: 0.5,
          max: 20.0,
          divisions: 39,
          activeColor: Colors.deepPurple,
          label: "${currentValue.toStringAsFixed(1)} km",
          onChanged: onChanged,
        ),
      ],
    );
  }
}
