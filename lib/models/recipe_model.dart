enum Category {
  breakfast,
  lunch,
  dinner,
  dessert,
  appetizer,
  snack,
  vegan,
  seafood,
}

class Recipe {
  final String id;
  final String name;
  final Category category;
  final String area;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> instructions;

  const Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.imageUrl,
    required this.ingredients,
    required this.instructions
});
}