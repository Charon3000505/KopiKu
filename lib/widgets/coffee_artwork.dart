import 'package:flutter/material.dart';
import 'package:flutter_apps/models/coffe.dart';

class CoffeeArtwork extends StatelessWidget {
  final CoffeeItem coffee;
  final bool expanded;

  const CoffeeArtwork({super.key, required this.coffee, this.expanded = false});

  List<Color> get _colors {
    switch (coffee.rarity) {
      case 'Legendary':
        return const [Color(0xFFAD7E4B), Color(0xFF54382B)];
      case 'Epic':
        return const [Color(0xFF9B897B), Color(0xFF594A48)];
      case 'Rare':
        return const [Color(0xFF98775B), Color(0xFF49382F)];
      default:
        return const [Color(0xFFAA8B6B), Color(0xFF5C4637)];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: coffee.id,
      child: Container(
        width: double.infinity,
        height: expanded ? null : 150,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: _colors,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: Image.asset(
                coffee.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    coffee.fallbackImagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _CoffeeIllustration(colors: _colors);
                    },
                  );
                },
              ),
            ),
            if (expanded)
              Positioned(
                top: 24,
                left: 24,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    coffee.id,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w700,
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

class _CoffeeIllustration extends StatelessWidget {
  final List<Color> colors;

  const _CoffeeIllustration({required this.colors});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 10,
            right: 10,
            child: Icon(
              Icons.coffee_rounded,
              size: 126,
              color: Colors.white.withValues(alpha: 0.11),
            ),
          ),
          const Positioned(
            left: 16,
            bottom: 18,
            child: Icon(
              Icons.coffee_rounded,
              size: 68,
              color: Color(0xE0F7E9D5),
            ),
          ),
        ],
      ),
    );
  }
}
