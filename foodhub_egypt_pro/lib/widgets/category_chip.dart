import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class CategoryChip extends StatelessWidget {

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,

      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 300,
        ),

        margin: const EdgeInsets.only(
          right: 12,
        ),

        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 12,
        ),

        decoration: BoxDecoration(

          borderRadius: BorderRadius.circular(
            30,
          ),

          color: isSelected
              ? AppColors.primary
              : Colors.white,

          boxShadow: [

            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.25)
                  : Colors.black12,

              blurRadius: 10,
              offset: const Offset(
                0,
                4,
              ),
            ),

          ],

          border: Border.all(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),

        child: Text(
          label,

          style: TextStyle(
            fontSize: 14,

            fontWeight: FontWeight.w600,

            color: isSelected
                ? Colors.white
                : AppColors.primary,
          ),
        ),
      ),
    );
  }
}