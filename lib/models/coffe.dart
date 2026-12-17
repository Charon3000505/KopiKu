class CoffeeItem {
  final String id;
  final String name;
  final String origin;
  final String roastLevel;
  final List<String> flavorNotes;
  final int caffeineLevel;
  final String rarity;
  final String description;

  String get imagePath =>
      'assets/coffee/${name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}.jpg';

  String get fallbackImagePath => 'assets/Papua Wamena.jpeg';

  const CoffeeItem({
    required this.id,
    required this.name,
    required this.origin,
    required this.roastLevel,
    required this.flavorNotes,
    required this.caffeineLevel,
    required this.rarity,
    required this.description,
  });
}
