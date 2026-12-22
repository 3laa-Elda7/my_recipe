
import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'favourites_screen.dart';
import 'recipe_detail_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // The shared favourites list.
  final List<Recipe> _favoriteRecipes = [];

  bool _isFavorite(Recipe recipe) {
    return _favoriteRecipes.any(
          (favorite) => favorite.id == recipe.id,
    );
  }

  void _toggleFavorite(Recipe recipe) {
    setState(() {
      final isAlreadyFavorite = _favoriteRecipes.any(
            (favorite) => favorite.id == recipe.id,
      );

      if (isAlreadyFavorite) {
        _favoriteRecipes.removeWhere(
              (favorite) => favorite.id == recipe.id,
        );
      } else {
        _favoriteRecipes.add(recipe);
      }
    });
  }

  void _openRecipe(Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return RecipeDetailScreen(
            recipe: recipe,
            isFavorite: _isFavorite(recipe),
            onFavoriteToggle: _toggleFavorite,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            favoriteRecipes: _favoriteRecipes,
            onFavoriteToggle: _toggleFavorite,
          ),

          FavouritesScreen(
            recipes: _favoriteRecipes,
            onRecipeTap: _openRecipe,
            onFavoriteToggle: _toggleFavorite,
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,

        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.surfaceColor,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor:
        AppTheme.darkGreenColor.withValues(alpha: 0.55),

        selectedFontSize: 12,
        unselectedFontSize: 12,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_rounded),
            label: 'Favourites',
          ),
        ],
      ),
    );
  }
}
