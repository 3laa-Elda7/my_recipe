class Recipe {
  final String id;
  final String name;
  final String category;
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
    required this.instructions,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure =  "'${json['strMeasure$i']}'";

      if (ingredient != null &&
          ingredient.toString().trim().isNotEmpty) {
        final ingredientName = ingredient.toString().trim();
        final ingredientMeasure = (measure).toString().trim();

        ingredients.add(
          ingredientMeasure.isEmpty
              ? ingredientName
              : '$ingredientMeasure $ingredientName',
        );
      }
    }

    final instructions = (json['strInstructions'] ?? '')
        .toString()
        .split(RegExp(r'\r?\n'))
        .map((step) => step.trim())
        .where((step) => step.isNotEmpty)
        .toList();

    return Recipe(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      imageUrl: (json['strMealThumb'] ?? '').toString(),
      ingredients: ingredients,
      instructions: instructions,
    );
  }
}