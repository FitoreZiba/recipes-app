import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../screens/meal_detail_screen.dart';

import 'meal_screen.dart';
import '../models/category.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => CatScreen();
}

class CatScreen extends State<CategoryScreen> {
  List<Category> categories = [];
  List<Category> filtered = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    categories = await ApiService().getCategories();
    filtered = categories;
    setState(() => loading = false);
  }

  void search(String query) {
    setState(() {
      filtered = categories
          .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

 @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Categories"),
      actions: [
        IconButton(
          icon: Icon(Icons.shuffle),
          onPressed: () async {
            try {
              final randomMeal = await ApiService().getRandomMeal();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MealDetailScreen(mealId: randomMeal.id),
                ),
              );
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Failed to load random meal: $e")),
              );
            }
          },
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
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8), 
                      child: CategoryCard(
                        category: filtered[index],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MealsByCategoryScreen(
                                categoryName: filtered[index].name,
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