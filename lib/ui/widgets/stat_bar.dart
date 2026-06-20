import 'package:flutter/material.dart';
import 'package:pokedex/ui/theme/theme.dart';

class StatBar extends StatelessWidget {
  final String label;
  final int value;
  final int maxValue;
  final Color color;

  const StatBar({
    super.key,
    required this.label,
    required this.value,
    this.maxValue = 255,
    this.color = accentRed,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = (value / maxValue).clamp(0.0, 1.0);
    final displayLabel = _labelFor(label);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(width: 80, child: Text(displayLabel, style: caption)),
          SizedBox(
            width: 36,
            child: Text(value.toString(), style: body2Bold, textAlign: TextAlign.right),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                backgroundColor: borderColor,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _labelFor(String apiName) {
    const map = {
      'hp': 'HP',
      'attack': 'Atk',
      'defense': 'Def',
      'special-attack': 'Sp.Atk',
      'special-defense': 'Sp.Def',
      'speed': 'Speed',
    };
    return map[apiName] ?? apiName;
  }
}

Color statColor(int value) {
  if (value < 50) return accentRed;
  if (value < 90) return accentYellow;
  return const Color(0xFF4CAF50);
}
