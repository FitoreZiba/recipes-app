import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/recepies.dart';



class ApiService {
    final String baseUrl = "https://www.themealdb.com/api/json/v1/1";

  Future<List<Category>> getCategories() async{
    final response = await http.get(Uri.parse("$baseUrl/categories.php"));

    if(response.statusCode==200){
      final data = jsonDecode(response.body);
      final List list = data["categories"];

      return list.map((json)=> Category.fromJson(json)).toList();
    }else{
      throw Exception("Failed to get categories");
    }
  }
 Future<List<Meal>> getMealsByCategory(String category) async {
  final response = await http.get(Uri.parse("$baseUrl/filter.php?c=$category"));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final List list = data["meals"] ?? [];

    
    return list.map((json) {
      final meal = Meal.fromJson(json);
    
      return Meal(
        idMeal: meal.idMeal,
        categoryName: category, 
        mealName: meal.mealName,
        mealThumbnail: meal.mealThumbnail,
      );
    }).toList();
  } else {
    throw Exception("Failed to load meals");
  }
}

   Future<List<Meal>> searchMeals(String query) async {
    final response =
        await http.get(Uri.parse("$baseUrl/search.php?s=$query"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["meals"] == null) return [];

      final List list = data["meals"];
      return list.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception("Failed to search meals");
    }
  }

  Future<Recepies> getRecepie(String id) async {
    final response =
        await http.get(Uri.parse("$baseUrl/lookup.php?i=$id"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Recepies.fromJson(data["meals"][0]);
    } else {
      throw Exception("Failed to load meal details");
    }
  }

   Future<Recepies> getRandomMeal() async {
    final response = await http.get(Uri.parse("$baseUrl/random.php"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Recepies.fromJson(data["meals"][0]);
    } else {
      throw Exception("Failed to load random meal");
    }
  }
  

}