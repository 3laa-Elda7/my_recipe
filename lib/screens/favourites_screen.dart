import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../theme/app_theme.dart';
import '../widgets/recipe_card.dart';

class FavouritesScreen extends StatelessWidget {
  final List<Recipe> recipes;
  final ValueChanged<Recipe> onRecipeTap;
  final ValueChanged<Recipe> onFavoriteToggle;

  const FavouritesScreen({
    super.key,
    required this.recipes,
    required this.onRecipeTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    final crossAxisCount = screenWidth >= 1100
        ? 4
        : screenWidth >= 700
        ? 3
        : 2;

    final childAspectRatio = crossAxisCount == 2
        ? 0.78
        : crossAxisCount == 3
        ? 0.92
        : 1.05;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Favourites',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: recipes.isEmpty
            ? _buildEmptyState()
            : Padding(
          padding: const EdgeInsets.all(20),
          child: GridView.builder(
            itemCount: recipes.length,
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 14,
              mainAxisSpacing: 16,
              childAspectRatio: childAspectRatio,
            ),
            itemBuilder: (context, index) {
              final recipe = recipes[index];

              return Stack(
                children: [
                  Positioned.fill(
                    child: RecipeCard(
                      recipe: recipe,
                      onTap: () => onRecipeTap(recipe),
                    ),
                  ),

                  Positioned(
                    top: 5,
                    right: 5,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          onFavoriteToggle(recipe);
                        },
                        icon: const Icon(
                          Icons.favorite_rounded,
                          color: AppTheme.primaryColor,
                        ),
                        tooltip: 'Remove from favourites',
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 75,
              color: AppTheme.primaryColor.withValues(alpha: 0.65),
            ),

            const SizedBox(height: 18),

            const Text(
              'No favourites yet',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkGreenColor,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Save your favourite recipes by tapping the heart icon.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: AppTheme.darkGreenColor.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
