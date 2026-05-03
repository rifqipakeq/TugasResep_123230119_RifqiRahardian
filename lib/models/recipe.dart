class Recipe {
  final String id;
  final String name;
  final String imageUrl;
  final String? category;
  final String? origin;
  final String? instructions;
  final List<String> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.category,
    this.origin,
    this.instructions,
    this.ingredients = const [],
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      imageUrl: json['strMealThumb'] ?? '',
      category: json['strCategory'],
      origin: json['strArea'],
      instructions: json['strInstructions'],
      ingredients: _parseIngredients(json),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'category': category,
      'origin': origin,
      'instructions': instructions,
      'ingredients': ingredients,
    };
  }

  factory Recipe.fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      category: map['category'],
      origin: map['origin'],
      instructions: map['instructions'],
      ingredients:
          (map['ingredients'] as List?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
    );
  }

  static List<String> _parseIngredients(Map<String, dynamic> json) {
    final ingredients = <String>[];

    for (var i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i']?.toString().trim();
      if (ingredient != null && ingredient.isNotEmpty) {
        ingredients.add(ingredient);
      }
    }

    return ingredients;
  }
}
