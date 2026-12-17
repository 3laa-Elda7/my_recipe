import 'package:flutter/material.dart';

import '../data/recipes.dart';
import '../models/recipe_model.dart';
import '../theme/app_theme.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/featured_recipe_card.dart';
import '../widgets/recipe_card.dart';
import '../widgets/section_heading.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Category? selectedCategory;

  List<Category> get availableCategories {
    final usedCategories = sampleRecipes
        .map((recipe) => recipe.category)
        .toSet();

    return Category.values
        .where((category) => usedCategories.contains(category))
        .toList();
  }

  List<Recipe> get filteredRecipes {
    if (selectedCategory == null) {
      return sampleRecipes;
    }

    return sampleRecipes
        .where((recipe) => recipe.category == selectedCategory)
        .toList();
  }

  void openRecipe(Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return RecipeDetailScreen(recipe: recipe);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recipes = filteredRecipes;

    final featuredRecipe = recipes.isNotEmpty
        ? recipes.first
        : null;

    final popularRecipes = recipes.length > 1
        ? recipes.sublist(1)
        : <Recipe>[];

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
        toolbarHeight: 76,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppTheme.backgroundColor,
        surfaceTintColor: Colors.transparent,
        title: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.ramen_dining_rounded,
                color: AppTheme.primaryColor,
                size: 25,
              ),
            ),

            const SizedBox(width: 11),

            const Text(
              'My Recipe',
              style: TextStyle(
                color: AppTheme.darkGreenColor,
                fontSize: 23,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.7,
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            // Intro Section

            Text(
              'LET’S GET COOKING',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.3,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'What would you like\nto cook today?',
              style: TextStyle(
                color: AppTheme.darkGreenColor,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                height: 1.18,
                letterSpacing: -0.8,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Discover delicious recipes and find your next favorite meal.',
              style: TextStyle(
                color: AppTheme.darkGreenColor.withValues(alpha: 0.65),
                fontSize: 14,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 26),

            // Categories

            CategoryFilterBar(
              categories: availableCategories,
              selectedCategory: selectedCategory,
              onCategorySelected: (category) {
                setState(() {
                  selectedCategory = category;
                });
              },
            ),

            const SizedBox(height: 28),

            // Featured Recipe

            if (featuredRecipe != null) ...[
              const SectionHeading(
                title: 'Featured Recipe',
              ),

              const SizedBox(height: 15),

              FeaturedRecipeCard(
                recipe: featuredRecipe,
                onTap: () => openRecipe(featuredRecipe),
              ),
            ],

            // Popular Recipes

            if (popularRecipes.isNotEmpty) ...[
              const SizedBox(height: 30),

              const SectionHeading(
                title: 'Popular Recipes',
              ),

              const SizedBox(height: 15),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: popularRecipes.length,
                gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 16,
                  childAspectRatio: childAspectRatio,
                ),
                itemBuilder: (context, index) {
                  final recipe = popularRecipes[index];

                  return RecipeCard(
                    recipe: recipe,
                    onTap: () => openRecipe(recipe),
                  );
                },
              ),
            ],

            if (recipes.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 50),
                child: Center(
                  child: Text(
                    'No recipes found.',
                    style: TextStyle(
                      color: AppTheme.darkGreenColor,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
