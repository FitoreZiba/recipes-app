class Recipes {
  final String id;
  final String name;
  final String thumbnail;
  final String instructions;
  final List<String> ingredients;
  final String ytLink;
  bool isFavorite;

  Recipes({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.instructions,
    required this.ingredients,
    required this.ytLink,
    this.isFavorite = false,
  });
  
  Recipes.fromJson(Map<String, dynamic> data)
    : id=data["idMeal"],
      name=data["strMeal"],
      instructions=data["strInstructions"],
      ytLink=data["strYoutube"] ?? "",
      ingredients=ing(data),
      thumbnail= data["strMealThumb"],
      isFavorite = false;

  static List<String> ing(Map<String, dynamic> data){
    List<String> list=[];
    for (int i = 1; i <= 20; i++) {
      final ingred = data['strIngredient$i'];
      final measures = data['strMeasure$i'];

      if(ingred != null && ingred.toString().isNotEmpty){
        list.add("$ingred ($measures)");
      }
    }
    return list;
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strInstructions': instructions,
    'strMealThumb': thumbnail,
    'strYoutube': ytLink,
    'ingredients': ingredients,
  };
}