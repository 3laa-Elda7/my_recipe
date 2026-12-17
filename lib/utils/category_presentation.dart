
import '../models/recipe_model.dart';

extension CategoryPresentation on Category {
  String get label {
    switch (this) {
      case Category.breakfast:
        return 'Breakfast';
      case Category.lunch:
        return 'Lunch';
      case Category.dinner:
        return 'Dinner';
      case Category.dessert:
        return 'Dessert';
      case Category.appetizer:
        return 'Appetizer';
      case Category.snack:
        return 'Snack';
      case Category.vegan:
        return 'Vegan';
      case Category.seafood:
        return 'Seafood';
    }
  }

  String get emoji {
    switch (this) {
      case Category.breakfast:
        return '🍳';
      case Category.lunch:
        return '🥗';
      case Category.dinner:
        return '🍲';
      case Category.dessert:
        return '🍰';
      case Category.appetizer:
        return '🥪';
      case Category.snack:
        return '🍿';
      case Category.vegan:
        return '🥑';
      case Category.seafood:
        return '🦐';
    }
  }
}
