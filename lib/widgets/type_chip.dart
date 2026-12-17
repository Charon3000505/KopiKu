import 'package:flutter/material.dart';

class TypeChip extends StatelessWidget {
  final String type;
  final bool onDark;

  const TypeChip({super.key, required this.type, this.onDark = false});

  Color get _color {
    switch (type) {
      case 'Common':
        return const Color(0xFF65836B);
      case 'Rare':
        return const Color(0xFF597D9B);
      case 'Epic':
        return const Color(0xFF8061A4);
      case 'Legendary':
        return const Color(0xFFAC7933);
      default:
        return const Color(0xFF76513D);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: onDark
            ? Colors.white.withValues(alpha: 0.18)
            : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        type,
        style: TextStyle(
          color: onDark ? Colors.white : color,
          fontSize: 10,
          height: 1,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
