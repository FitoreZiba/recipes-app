import 'package:recepies_app/models/recipes.dart';

class Category {
final String id;
final String name;
final String img;
final String descp;
 List<Recipes> recipes;

  Category({
 required this.id,
 required this.name,
 required this.img,
 required this.descp,
 required this.recipes
  });

  Category.fromJson(Map<String, dynamic> data)
  : id=data["idCategory"],
    name= data["strCategory"],
    img=data["strCategoryThumb"],
    descp=data["strCategoryDescription"],
    recipes=[];

    Map<String,dynamic> toJson()=>{
    "idCategory" : id,
    "strCategory": name,
    "strCategoryThumb": img,
    "strCategoryDescription": descp,
    
    };
}