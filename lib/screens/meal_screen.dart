import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealsByCategoryScreen extends StatefulWidget {
  final String categoryName;

  const MealsByCategoryScreen({super.key, required this.categoryName});

  @override
  State<MealsByCategoryScreen> createState() => MealsByCat();
}

class MealsByCat extends State<MealsByCategoryScreen> {
  List<Meal> meals = [];
  List<Meal> filtered = [];
  bool loading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    try {
      setState(() {
        loading = true;
        error = '';
      });
      meals = await ApiService().getMealsByCategory(widget.categoryName);
      filtered = meals;
      print("Loaded ${meals.length} meals for category: ${widget.categoryName}");
    } catch (e) {
      setState(() {
        error = e.toString();
      });
      print("Error loading meals: $e");
    } finally {
      setState(() => loading = false);
    }
  }

  void search(String query) async {
    if (query.isEmpty) {
      setState(() => filtered = meals);
      return;
    }

    try {
      List<Meal> results = await ApiService().searchMeals(query);
      setState(() {
        filtered = results
            .where((m) => meals.any((x) => x.idMeal == m.idMeal))
            .toList();
      });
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
                            return MealCard(
                              meal: filtered[index],
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MealDetailScreen(
                                      mealId: filtered[index].idMeal,
                                    ),
                                  ),
                                );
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