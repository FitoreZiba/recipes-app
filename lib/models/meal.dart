class Meal {
  final String idMeal;
  final String categoryName;
  final String mealName;
  final String mealThumbnail;



  Meal({
    required this.idMeal,
    required this.categoryName,
    required this.mealName,
    required this.mealThumbnail,
  });


  Meal.fromJson(Map<String,dynamic> data)
    : idMeal= data["idMeal"],
      categoryName=data["strCategory"] ?? "",
      mealThumbnail=data["strMealThumb"],
      mealName = data["strMeal"];

  get id => idMeal;
  get name => mealName;
  get cName=>categoryName;
  get thumbnail => mealThumbnail;


  
  Map<String, dynamic> toJson() => {
    "idMeal" : idMeal,
    "strCategory":categoryName,
    "strMealThumb": mealThumbnail,
    "strMeal":mealName,
  };

}