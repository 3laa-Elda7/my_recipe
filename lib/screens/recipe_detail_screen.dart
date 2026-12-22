import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../theme/app_theme.dart';
import '../utils/category_presentation.dart';
import '../widgets/ingredient_checklist.dart';
import '../widgets/instruction_steps.dart';
import '../widgets/recipe_image.dart';
import '../widgets/section_heading.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;
  final bool isFavorite;
  final ValueChanged<Recipe> onFavoriteToggle;

  const RecipeDetailScreen({
    super.key,
    required this.recipe,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });


  @override
  State<RecipeDetailScreen> createState() =>
      _RecipeDetailScreenState();

}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final Set<int> _checkedIngredients = {};
  final GlobalKey _instructionsKey = GlobalKey();

  bool _isFavorite = false;

  void _toggleIngredient(int index) {
    setState(() {
      if (_checkedIngredients.contains(index)) {
        _checkedIngredients.remove(index);
      } else {
        _checkedIngredients.add(index);
      }
    });
  }

  void _startCooking() {
    final targetContext = _instructionsKey.currentContext;

    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        alignment: 0.05,
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;
    final topPadding = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Hero Image
                SliverToBoxAdapter(
                  child: Stack(
                    children: [
                      Hero(
                        tag: 'recipe-image-${recipe.id}',
                        child: RecipeImage(
                          imageUrl: recipe.imageUrl,
                          height: 330,
                          width: double.infinity,
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(25),
                          ),
                        ),
                      ),

                      Positioned(
                        top: topPadding + 14,
                        left: 18,
                        child: _HeroButton(
                          icon: Icons.arrow_back_rounded,
                          onTap: () => Navigator.pop(context),
                        ),
                      ),

                      Positioned(
                        top: topPadding + 14,
                        right: 18,
                        child: _HeroButton(
                          icon: _isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          onTap: () {
                            setState(() {
                              _isFavorite = !_isFavorite;
                            });

                            widget.onFavoriteToggle(recipe);
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // Recipe Content
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      24,
                      20,
                      30,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category and Area
                        Row(
                          children: [
                            _RecipeTag(
                              text: recipe.category.label,
                              isPrimary: true,
                            ),
                            const SizedBox(width: 10),
                            _RecipeTag(
                              text: recipe.area,
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Recipe Name
                        Text(
                          recipe.name,
                          style: const TextStyle(
                            color: AppTheme.darkGreenColor,
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Ingredients
                        const SectionHeading(
                          title: 'Ingredients',
                        ),

                        const SizedBox(height: 15),

                        IngredientChecklist(
                          ingredients: recipe.ingredients,
                          checkedIngredients: _checkedIngredients,
                          onToggle: _toggleIngredient,
                        ),

                        const SizedBox(height: 32),

                        // Instructions
                        KeyedSubtree(
                          key: _instructionsKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SectionHeading(
                                title: 'Instructions',
                              ),
                              const SizedBox(height: 18),
                              InstructionSteps(
                                instructions: recipe.instructions,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Fixed Bottom Button
          Container(
            padding: const EdgeInsets.fromLTRB(20, 13, 20, 10),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _startCooking,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Start Cooking'),
                      SizedBox(width: 9),
                      Icon(Icons.arrow_forward_rounded),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeroButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.4),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 46,
          height: 46,
          child: Icon(
            icon,
            color: Colors.white,
            size: 23,
          ),
        ),
      ),
    );
  }
}

class _RecipeTag extends StatelessWidget {
  final String text;
  final bool isPrimary;

  const _RecipeTag({
    required this.text,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: isPrimary
            ? AppTheme.primaryColor
            : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: isPrimary
            ? null
            : Border.all(
          color: AppTheme.darkGreenColor.withValues(
            alpha: 0.25,
          ),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isPrimary
              ? Colors.white
              : AppTheme.darkGreenColor,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
