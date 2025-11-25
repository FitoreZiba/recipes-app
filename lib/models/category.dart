class Category {
final String id;
final String name;
final String img;
final String descp;

  Category({
 required this.id,
 required this.name,
 required this.img,
 required this.descp,
  });

  Category.fromJson(Map<String, dynamic> data)
  : id=data["idCategory"],
    name= data["strCategory"],
    img=data["strCategoryThumb"],
    descp=data["strCategoryDescription"];

    Map<String,dynamic> toJson()=>{
    "idCategory" : id,
    "strCategory": name,
    "strCategoryThumb": img,
    "strCategoryDescription": descp,
    };
}