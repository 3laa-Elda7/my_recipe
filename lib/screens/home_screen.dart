import 'dart:math';

import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../services/recipe_api.dart';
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
  String? selectedCategory;

  final TextEditingController _searchController =
  TextEditingController();

  final RecipeApi _recipeApi = RecipeApi();

  late Future<List<Recipe>> _recipesFuture;

  String _searchQuery = '';

  String getRandomLetter() {
    const letters = 'abcdefghijklmnopqrstuvwxyz';
    return letters[Random().nextInt(letters.length)];
  }
  late String _currentQuery;

  Recipe? _recommendedRecipe;

  int _requestId = 0;

  @override
  void initState() {
    super.initState();

    _currentQuery = getRandomLetter();
    _loadRecipes(_currentQuery);
    _recipesFuture = _loadRecipes(_currentQuery);
  }

  Future<List<Recipe>> _loadRecipes(String query) async {
    final requestId = ++_requestId;

    final recipes = await _recipeApi.searchRecipes(query);

    if (mounted && requestId == _requestId) {
      _recommendedRecipe = getRandomRecipe(recipes);
    }

    return recipes;
  }

  Recipe? getRandomRecipe(List<Recipe> recipes) {
    return recipes.isEmpty
        ? null
        : (List.of(recipes)..shuffle()).first;
  }

  void _searchRecipes(String query) {
    final cleanQuery = query.trim();

    _currentQuery = cleanQuery.isEmpty ? 'chicken' : cleanQuery;

    setState(() {
      _searchQuery = cleanQuery;
      selectedCategory = null;
      _recommendedRecipe = null;

      _recipesFuture = _loadRecipes(_currentQuery);
    });
  }

  void _retrySearch() {
    setState(() {
      _recommendedRecipe = null;
      _recipesFuture = _loadRecipes(_currentQuery);
    });
  }

  void _selectCategory(
      String? category,
      List<Recipe> allRecipes,
      ) {
    final categoryRecipes = category == null
        ? allRecipes
        : allRecipes
        .where((recipe) => recipe.category == category)
        .toList();

    setState(() {
      selectedCategory = category;
      _recommendedRecipe = getRandomRecipe(categoryRecipes);
    });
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
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildLoadingState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 65),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildErrorState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 45),
      child: Column(
        children: [
          const Icon(
            Icons.wifi_off_rounded,
            size: 55,
            color: AppTheme.primaryColor,
          ),

          const SizedBox(height: 15),

          const Text(
            'Something went wrong!',
            style: TextStyle(
              color: AppTheme.darkGreenColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Check your internet connection and try again.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.darkGreenColor.withValues(alpha: 0.65),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 18),

          ElevatedButton.icon(
            onPressed: _retrySearch,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 50),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 55,
              color: AppTheme.primaryColor,
            ),
            SizedBox(height: 14),
            Text(
              'No recipes found.',
              style: TextStyle(
                color: AppTheme.darkGreenColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Try searching for another meal.',
              style: TextStyle(
                color: AppTheme.darkGreenColor,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeContent(List<Recipe> allRecipes) {
    final categories = allRecipes
        .map((recipe) => recipe.category)
        .where((category) => category.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final recipes = selectedCategory == null
        ? allRecipes
        : allRecipes
        .where(
          (recipe) => recipe.category == selectedCategory,
    )
        .toList();

    final recommendedRecipe = recipes.isEmpty
        ? null
        : recipes.firstWhere(
          (recipe) => recipe.id == _recommendedRecipe?.id,
      orElse: () => recipes.first,
    );

    final popularRecipes = recipes
        .where(
          (recipe) => recipe.id != recommendedRecipe?.id,
    )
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

    if (recipes.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Categories

        CategoryFilterBar(
          categories: categories,
          selectedCategory: selectedCategory,
          onCategorySelected: (category) {
            _selectCategory(category, allRecipes);
          },
        ),

        const SizedBox(height: 28),

        // Recommended Recipe

        if (recommendedRecipe != null) ...[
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
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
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
              textInputAction: TextInputAction.search,

              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },

              onSubmitted: _searchRecipes,

              decoration: InputDecoration(
                hintText: 'Search recipes...',
                prefixIcon: const Icon(Icons.search_rounded),

                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                  onPressed: () {
                    _searchController.clear();
                    _searchRecipes('');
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

            // API Results

            FutureBuilder<List<Recipe>>(
              future: _recipesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return _buildLoadingState();
                }

                if (snapshot.hasError) {
                  return _buildErrorState();
                }

                final recipes = snapshot.data ?? [];

                if (recipes.isEmpty) {
                  return _buildEmptyState();
                }

                return _buildHomeContent(recipes);
              },
            ),
          ],
        ),
      ),
    );
  }
}
