import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/recepies.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => MealDetail();
}

class MealDetail extends State<MealDetailScreen> {
  Recepies? recipe;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadRecipe();
  }

  Future<void> loadRecipe() async {
    recipe = await ApiService().getRecepie(widget.mealId);
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recipe Details")),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: Image.network(recipe!.thumbnail),
                  ),
                  SizedBox(height: 16),
                  Text(recipe!.name,
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),

                  SizedBox(height: 16),
                  Text("Ingredients",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),

                ...recipe!.ingredients.map(
                  (ingredient) => Text(ingredient),
                ),

                  SizedBox(height: 16),
                  Text("Instructions",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(recipe!.instructions),

                  if (recipe!.ytLink.isNotEmpty) ...[
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => launchUrl(Uri.parse(recipe!.ytLink)),
                      child: Text("Watch on YouTube"),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}
