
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
  final List<Recipe> favoriteRecipes;
  final ValueChanged<Recipe> onFavoriteToggle;

  const HomeScreen({
    super.key,
    required this.favoriteRecipes,
    required this.onFavoriteToggle,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Category? selectedCategory;

  final TextEditingController _searchController =
  TextEditingController();

  String _searchQuery = '';

  Recipe? _recommendedRecipe;

  @override
  void initState() {
    super.initState();
    _recommendedRecipe = getRandomRecipe(sampleRecipes);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Recipe? getRandomRecipe(List<Recipe> recipes) {
    return recipes.isEmpty
        ? null
        : (List.of(recipes)..shuffle()).first;
  }

  List<Category> get availableCategories {
    final usedCategories = sampleRecipes
        .map((recipe) => recipe.category)
        .toSet();

    return Category.values
        .where((category) => usedCategories.contains(category))
        .toList();
  }

  List<Recipe> get filteredRecipes {
    final query = _searchQuery.trim().toLowerCase();

    return sampleRecipes.where((recipe) {
      final matchesCategory = selectedCategory == null ||
          recipe.category == selectedCategory;

      final matchesSearch = recipe.name
          .toLowerCase()
          .contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  bool isFavorite(Recipe recipe) {
    return widget.favoriteRecipes.any(
          (favorite) => favorite.id == recipe.id,
    );
  }

  void openRecipe(Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return RecipeDetailScreen(
            recipe: recipe,
            isFavorite: isFavorite(recipe),
            onFavoriteToggle: widget.onFavoriteToggle,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recipes = filteredRecipes;
    final recommendedRecipe = _recommendedRecipe;

    final popularRecipes = recipes
        .where((recipe) => recipe.id != recommendedRecipe?.id)
        .toList();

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

            // Search Bar

            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search recipes...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                  onPressed: () {
                    _searchController.clear();

                    setState(() {
                      _searchQuery = '';
                    });
                  },
                  icon: const Icon(Icons.close_rounded),
                ),
                filled: true,
                fillColor: AppTheme.surfaceColor,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    color: AppTheme.primaryColor,
                    width: 1.2,
                  ),
                ),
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

                  final categoryRecipes = category == null
                      ? sampleRecipes
                      : sampleRecipes
                      .where(
                        (recipe) => recipe.category == category,
                  )
                      .toList();

                  _recommendedRecipe =
                      getRandomRecipe(categoryRecipes);
                });
              },
            ),

            const SizedBox(height: 28),

            // Recommended Recipe

            if (recommendedRecipe != null &&
                recipes.any(
                      (recipe) => recipe.id == recommendedRecipe.id,
                )) ...[
              const SectionHeading(
                title: 'Recommended Recipe',
              ),

              const SizedBox(height: 15),

              FeaturedRecipeCard(
                recipe: recommendedRecipe,
                onTap: () => openRecipe(recommendedRecipe),
                isFavorite: isFavorite(recommendedRecipe),
                onFavoriteTap: () {
                  widget.onFavoriteToggle(recommendedRecipe);
                },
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
                    isFavorite: isFavorite(recipe),
                    onFavoriteTap: () {
                      widget.onFavoriteToggle(recipe);
                    },
                  );
                },
              ),
            ],

            // Empty State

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
