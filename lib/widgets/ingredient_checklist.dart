
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class IngredientChecklist extends StatelessWidget {
  final List<String> ingredients;
  final Set<int> checkedIngredients;
  final ValueChanged<int> onToggle;

  const IngredientChecklist({
    super.key,
    required this.ingredients,
    required this.checkedIngredients,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: List.generate(ingredients.length, (index) {
          final isChecked = checkedIngredients.contains(index);

          return InkWell(
            onTap: () => onToggle(index),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 23,
                    height: 23,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isChecked
                            ? AppTheme.primaryColor
                            : Colors.grey.shade400,
                        width: 1.5,
                      ),
                      color: isChecked
                          ? AppTheme.primaryColor
                          : Colors.transparent,
                    ),
                    child: isChecked
                        ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 15,
                    )
                        : null,
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Text(
                      ingredients[index],
                      style: TextStyle(
                        color: AppTheme.darkGreenColor,
                        fontSize: 14,
                        decoration: isChecked
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
