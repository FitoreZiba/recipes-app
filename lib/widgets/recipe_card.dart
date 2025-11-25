import 'package:flutter/material.dart';

class RecepieCard extends StatelessWidget {
  final String ingred;
  final String measure;

  const RecepieCard.RecipeCard({super.key, required this.ingred, required this.measure});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(ingred), Text(measure)],
      ),
    );
  }
}
