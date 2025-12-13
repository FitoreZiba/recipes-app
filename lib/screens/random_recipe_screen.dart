import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/recipes.dart';
import 'meal_detail_screen.dart';

class RandomRecipeScreen extends StatefulWidget {
  const RandomRecipeScreen({super.key});

  @override
  State<RandomRecipeScreen> createState() => _RandomRecipeScreenState();
}

class _RandomRecipeScreenState extends State<RandomRecipeScreen> {
  Recipes? randomRecipe;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadRandomRecipe();
  }

  Future<void> _loadRandomRecipe() async {
    try {
      
      final randomMeal = await ApiService().getRandomMeal();
      randomRecipe = await ApiService().getRecepie(randomMeal.id);
    } catch (e) {
      print('Error loading random recipe: $e');
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recipe of the Day")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : randomRecipe == null
              ? Center(child: Text("No recipe found"))
              : _buildRecipeCard(),
    );
  }

  Widget _buildRecipeCard() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              randomRecipe!.thumbnail,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 16),
          Text(
            randomRecipe!.name,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MealDetailScreen(recipe: randomRecipe!),
                ),
              );
            },
            child: Text("View Full Recipe"),
          ),
        ],
      ),
    );
  }
}