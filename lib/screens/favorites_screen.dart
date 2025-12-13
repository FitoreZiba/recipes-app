import 'package:flutter/material.dart';
import '../models/recipes.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final List<Recipes> allRecipes;
  const FavoritesScreen({super.key, required this.allRecipes});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late List<Recipes> favorites;

  @override
  void initState() {
    super.initState();
    updateFavorites();
  }

  void updateFavorites() {
    favorites = widget.allRecipes.where((r) => r.isFavorite).toList();
  }

  @override
  void didUpdateWidget(FavoritesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    updateFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favorites")),
      body: favorites.isEmpty
          ? Center(child: Text("No favorites yet"))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final recipe = favorites[index];
                return ListTile(
                  leading: Image.network(recipe.thumbnail),
                  title: Text(recipe.name),
                  trailing: IconButton(
                    icon: Icon(
                      recipe.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      setState(() {
                        recipe.isFavorite = !recipe.isFavorite;
                        updateFavorites();
                      });
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealDetailScreen(recipe: recipe),
                      ),
                    ).then((_) {
                      setState(() {
                        updateFavorites();
                      });
                    });
                  },
                );
              },
            ),
    );
  }
}