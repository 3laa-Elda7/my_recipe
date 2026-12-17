
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class InstructionSteps extends StatelessWidget {
  final List<String> instructions;

  const InstructionSteps({
    super.key,
    required this.instructions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(instructions.length, (index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppTheme.primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (index != instructions.length - 1)
                    Container(
                      width: 2,
                      height: 35,
                      color: Colors.grey.withValues(alpha: 0.25),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    instructions[index],
                    style: TextStyle(
                      color: AppTheme.darkGreenColor.withValues(
                        alpha: 0.85,
                      ),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
