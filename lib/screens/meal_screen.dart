import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal.dart';
import '../models/recipes.dart'; 
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';


Map<String, List<Recipes>> _categoryRecipesCache = {};

class MealsByCategoryScreen extends StatefulWidget {
  final String categoryName;
  final List<Recipes> initialRecipes; 

  const MealsByCategoryScreen({super.key, required this.categoryName, required this.initialRecipes});

  @override
  State<MealsByCategoryScreen> createState() => MealsByCat();
}

class MealsByCat extends State<MealsByCategoryScreen> {
  List<Meal> meals = [];
  List<Recipes> recipes = []; 
  List<Recipes> filtered = [];
  bool loading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    if (widget.initialRecipes.isNotEmpty) {
      recipes = widget.initialRecipes;
      filtered = widget.initialRecipes;
      loading = false;
    } else {
      loadMeals();
    }
  }

  Future<void> loadMeals() async {
      if (_categoryRecipesCache.containsKey(widget.categoryName)) {
      if (mounted) {
        setState(() {
          recipes = _categoryRecipesCache[widget.categoryName]!;
          filtered = _categoryRecipesCache[widget.categoryName]!;
          loading = false;
        });
      }
      return;
    }
    try {
      if (mounted) {
        setState(() {
          loading = true;
          error = '';
        });
      }
      
      meals = await ApiService().getMealsByCategory(widget.categoryName);
      
      
      List<Recipes> tempRecipes = [];
      for (var meal in meals) {
        try {
          
          final recipe = await ApiService().getRecepie(meal.idMeal);
          tempRecipes.add(recipe);
        } catch (e) {
          print("Error loading recipe ${meal.idMeal}: $e");
        }
      }
             _categoryRecipesCache[widget.categoryName] = tempRecipes;

      if (mounted) {
        setState(() {
          recipes = tempRecipes;
          filtered = tempRecipes;
        });
      }
      
      print("Loaded ${recipes.length} recipes for category: ${widget.categoryName}");
    } catch (e) {
      if (mounted) {
        setState(() {
          error = e.toString();
        });
      }
      print("Error loading meals: $e");
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  void search(String query) async {
    if (query.isEmpty) {
      if (mounted) {
        setState(() => filtered = recipes);
      }
      return;
    }

    try {
      List<Meal> mealResults = await ApiService().searchMeals(query);
      
      
      if (mounted) {
        setState(() {
          filtered = recipes
              .where((recipe) => mealResults.any((meal) => meal.idMeal == recipe.id))
              .toList();
        });
      }
    } catch (e) {
      print("Search error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(child: Text("Error: $error"))
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextField(
                        onChanged: search,
                        decoration: InputDecoration(
                          labelText: "Search meals",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0), 
                          ),
                          filled: true,
                          fillColor: const Color.fromARGB(255, 255, 255, 255), 
                        ),
                      ),
                    ),
                    if (filtered.isEmpty)
                      Expanded(
                        child: Center(
                          child: Text(
                            "No meals found",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      )
                    else
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.all(10),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.8,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final recipe = filtered[index];
                            return MealCard(
                              meal: meals.firstWhere((m) => m.idMeal == recipe.id, orElse: () => Meal(
                                idMeal: recipe.id,
                                categoryName: recipe.name,
                                mealName: recipe.name,
                                mealThumbnail: recipe.thumbnail,
                              )),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MealDetailScreen(
                                      recipe: recipe, 
                                    ),
                                  ),
                                ).then((_) {
                                  if (mounted) {
                                    setState(() {});
                                  }
                                });
                              },
                            );
                          },
                        ),
                      ),
                  ],
                ),
    );
  }
}