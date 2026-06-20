import 'package:flutter/material.dart';
import 'package:pokedex/ui/theme/theme.dart';
import 'package:pokedex/utils/utils.dart';

class TypeChip extends StatelessWidget {
  final String typeName;
  final bool isSelected;
  final VoidCallback? onTap;
  final double fontSize;

  const TypeChip({
    super.key,
    required this.typeName,
    this.isSelected = false,
    this.onTap,
    this.fontSize = 12,
  });

  @override
  Widget build(BuildContext context) {
    final color = typeColor(typeName);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected ? color : color.withOpacity(0.18),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : color.withOpacity(0.5),
            width: 1.2,
          ),
        ),
        child: Text(
          formatPokemonName(typeName),
          style: TextStyle(
            color: isSelected ? Colors.white : color,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
