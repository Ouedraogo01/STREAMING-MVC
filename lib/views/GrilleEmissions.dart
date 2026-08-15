import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

import '../models/emission.dart';
import 'CarteEmission.dart';

class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final Function(Emission) onTap;

  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 160,
      minSpacing: 10,
      children: emissions.map((emission) {
        return SizedBox(
          height: 250,
          child: CarteEmission(
            emission: emission,
            onTap: () {
              onTap(emission);
            },
          ),
        );
      }).toList(),
    );
  }
}
