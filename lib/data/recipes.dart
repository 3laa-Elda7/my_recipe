import '../models/recipe_model.dart';

const List<Recipe> sampleRecipes = [
  Recipe(
    id: '1',
    name: 'Creamy Garlic Chicken',
    category: Category.dinner,
    area: 'Italian',
    imageUrl:
    'https://images.unsplash.com/photo-1532550907401-a500c9a57435?w=800',
    ingredients: [
      '2 chicken breasts',
      '4 garlic cloves',
      '1 cup heavy cream',
      '2 tablespoons butter',
      '1/2 cup parmesan cheese',
      'Salt and black pepper',
    ],
    instructions: [
      'Season the chicken breasts with salt and black pepper.',
      'Melt butter in a pan over medium heat.',
      'Cook the chicken until golden brown on both sides.',
      'Add minced garlic and cook for one minute.',
      'Pour in the heavy cream and add parmesan cheese.',
      'Simmer until the sauce thickens and the chicken is fully cooked.',
      'Serve warm with your favorite side dish.',
    ],
  ),

  Recipe(
    id: '2',
    name: 'Classic Pancakes',
    category: Category.breakfast,
    area: 'American',
    imageUrl:
    'https://images.unsplash.com/photo-1528207776546-365bb710ee93?w=800',
    ingredients: [
      '1 cup all-purpose flour',
      '1 tablespoon sugar',
      '1 teaspoon baking powder',
      '1 egg',
      '3/4 cup milk',
      '2 tablespoons melted butter',
    ],
    instructions: [
      'Mix the flour, sugar, and baking powder in a bowl.',
      'Whisk the egg, milk, and melted butter in another bowl.',
      'Combine the wet and dry ingredients.',
      'Heat a non-stick pan over medium heat.',
      'Pour a small amount of batter into the pan.',
      'Flip when bubbles appear and cook the other side.',
      'Serve with maple syrup and fresh fruits.',
    ],
  ),

  Recipe(
    id: '3',
    name: 'Fresh Caesar Salad',
    category: Category.lunch,
    area: 'Mexican',
    imageUrl:
    'https://images.unsplash.com/photo-1550304943-4f24f54ddde9?w=800',
    ingredients: [
      '1 large romaine lettuce',
      '1 cup grilled chicken',
      '1/2 cup parmesan cheese',
      '1 cup croutons',
      '3 tablespoons Caesar dressing',
      'Black pepper',
    ],
    instructions: [
      'Wash and chop the romaine lettuce.',
      'Cut the grilled chicken into small pieces.',
      'Place the lettuce in a large bowl.',
      'Add the chicken, croutons, and parmesan cheese.',
      'Pour the Caesar dressing over the salad.',
      'Toss everything together and serve immediately.',
    ],
  ),

  Recipe(
    id: '4',
    name: 'Chocolate Brownies',
    category: Category.dessert,
    area: 'American',
    imageUrl:
    'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=800',
    ingredients: [
      '1/2 cup melted butter',
      '1 cup sugar',
      '2 eggs',
      '1/3 cup cocoa powder',
      '1/2 cup all-purpose flour',
      '1 teaspoon vanilla extract',
      '1/4 teaspoon salt',
    ],
    instructions: [
      'Preheat the oven to 180°C.',
      'Mix melted butter and sugar in a bowl.',
      'Add the eggs and vanilla extract.',
      'Stir in cocoa powder, flour, and salt.',
      'Pour the batter into a greased baking pan.',
      'Bake for 20–25 minutes.',
      'Let the brownies cool before cutting.',
    ],
  ),

  Recipe(
    id: '5',
    name: 'Crispy Shrimp Tacos',
    category: Category.seafood,
    area: 'Mexican',
    imageUrl:
    'https://images.unsplash.com/photo-1551504734-5ee1c4a1479b?w=800',
    ingredients: [
      '300g peeled shrimp',
      '6 small tortillas',
      '1 cup shredded cabbage',
      '1/2 cup sour cream',
      '1 lime',
      '1 teaspoon paprika',
      'Salt and black pepper',
    ],
    instructions: [
      'Season the shrimp with paprika, salt, and black pepper.',
      'Cook the shrimp in a hot pan until pink and fully cooked.',
      'Mix sour cream with lime juice.',
      'Warm the tortillas in a pan.',
      'Add cabbage and cooked shrimp to each tortilla.',
      'Top with the lime sauce and serve.',
    ],
  ),

  Recipe(
    id: '6',
    name: 'Bruschetta',
    category: Category.appetizer,
    area: 'Italian',
    imageUrl:
    'https://images.unsplash.com/photo-1572695157366-5e585ab2b69f?w=800',
    ingredients: [
      '1 French baguette',
      '3 ripe tomatoes',
      '2 garlic cloves',
      'Fresh basil leaves',
      '2 tablespoons olive oil',
      'Salt and black pepper',
    ],
    instructions: [
      'Dice the tomatoes into small pieces.',
      'Chop the fresh basil and garlic.',
      'Mix tomatoes, basil, garlic, olive oil, salt, and pepper.',
      'Slice the baguette into small pieces.',
      'Toast the bread until golden and crispy.',
      'Spoon the tomato mixture over each slice.',
      'Serve immediately.',
    ],
  ),
];
