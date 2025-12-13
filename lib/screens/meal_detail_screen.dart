import 'package:flutter/material.dart';
import '../models/recipes.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailScreen extends StatefulWidget {
  final Recipes recipe;
  const MealDetailScreen({super.key, required this.recipe});

  @override
  State<MealDetailScreen> createState() => MealDetail();
}

class MealDetail extends State<MealDetailScreen> {
  void toggleFavorite() {
    setState(() {
      widget.recipe.isFavorite = !widget.recipe.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recipe Details"),
        actions: [
          IconButton(
            icon: Icon(
              widget.recipe.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: toggleFavorite,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(widget.recipe.thumbnail),
            ),
            SizedBox(height: 16),
            Text(widget.recipe.name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text("Ingredients",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            ...widget.recipe.ingredients.map((ingredient) => Text(ingredient)),
            SizedBox(height: 16),
            Text("Instructions",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(widget.recipe.instructions),
            if (widget.recipe.ytLink.isNotEmpty) ...[
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => launchUrl(Uri.parse(widget.recipe.ytLink)),
                child: Text("Watch on YouTube"),
              ),
            ],
          ],
        ),
      ),
    );
  }
}