import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/recipes.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import 'favorites_screen.dart';
import 'meal_detail_screen.dart';
import 'meal_screen.dart';
import '../services/notification_service.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  List<Category> categories = [];
  List<Category> filtered = [];
  bool loading = true;
  Map<String, List<Recipes>> categoryRecipesMap = {};

  @override
  void initState() {
    super.initState();
    loadCategories();
    
    NotificationService.initialize(
    onNotificationTap: _showRandomRecipe,
  );

   WidgetsBinding.instance.addPostFrameCallback((_) {
    NotificationService.showWelcomeNotification();
  });

  }

  

  Future<void> loadCategories() async {
  try {
    categories = await ApiService().getCategories();
    filtered = categories;
    
    setState(() => loading = false);
    
    _loadRecipesInBackground();
    
  } catch (e) {
    print("Failed to load categories: $e");
    setState(() => loading = false);
  }
}

Future<void> _loadRecipesInBackground() async {
  for (var category in categories) {
    try {
      final meals = await ApiService().getMealsByCategory(category.name);
      
      final recipeFutures = meals.map((meal) => 
          ApiService().getRecepie(meal.id)
      );
      
      final fullRecipes = await Future.wait(recipeFutures);
      
      setState(() {
        category.recipes = fullRecipes;
        categoryRecipesMap[category.name] = fullRecipes;
      });
      
    } catch (e) {
      print("Failed to load recipes for ${category.name}: $e");
    }
  }
}

  void search(String query) {
    setState(() {
      filtered = categories
          .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _showRandomRecipe() {
    List<Recipes> allRecipes = [];
    for (var category in categories) {
      allRecipes.addAll(category.recipes);
    }
    
    if (allRecipes.isNotEmpty) {
      final randomRecipe = allRecipes[DateTime.now().millisecondsSinceEpoch % allRecipes.length];
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MealDetailScreen(recipe: randomRecipe),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No recipes available")),
      );
    }
  }

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        actions: [
          
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoritesScreen(
                    allRecipes: categories.expand((c) => c.recipes).toList(),
                  ),
                ),
              );
              setState(() {}); 
            },
          ),
          IconButton(
            icon: Icon(Icons.shuffle),
            onPressed: _showRandomRecipe,
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    onChanged: search,
                    decoration: InputDecoration(
                      labelText: "Search categories",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      filled: true,
                      fillColor: const Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final category = filtered[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: CategoryCard(
                          category: category,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MealsByCategoryScreen(
                                  categoryName: category.name,
                                  initialRecipes: categoryRecipesMap[category.name] ?? [], 
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}