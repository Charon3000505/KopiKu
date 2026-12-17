import 'package:flutter/material.dart';
import 'package:flutter_apps/models/coffe.dart';
import 'package:flutter_apps/widgets/coffee_artwork.dart';
import 'package:flutter_apps/widgets/type_chip.dart';

class DetailPage extends StatelessWidget {
  final CoffeeItem coffee;

  const DetailPage({super.key, required this.coffee});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF33241D);
    const muted = Color(0xFF88776D);
    const accent = Color(0xFF76513D);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EF),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 290,
            backgroundColor: const Color(0xFF49382F),
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                coffee.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  shadows: [Shadow(blurRadius: 8, color: Colors.black54)],
                ),
              ),
              titlePadding: const EdgeInsetsDirectional.fromSTEB(72, 0, 20, 17),
              background: CoffeeArtwork(coffee: coffee, expanded: true),
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            color: accent,
                            size: 18,
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              coffee.origin,
                              style: const TextStyle(
                                color: muted,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          TypeChip(type: coffee.rarity),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          Expanded(
                            child: _InfoTile(
                              icon: Icons.local_cafe_outlined,
                              label: 'SANGRAI',
                              value: coffee.roastLevel,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _InfoTile(
                              icon: Icons.bolt_outlined,
                              label: 'KAFEIN',
                              value: '${coffee.caffeineLevel}/100',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 27),
                      const _SectionHeading(
                        icon: Icons.spa_outlined,
                        title: 'Karakter rasa',
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: coffee.flavorNotes
                            .map((note) => _FlavorChip(label: note))
                            .toList(),
                      ),
                      const SizedBox(height: 27),
                      const _SectionHeading(
                        icon: Icons.menu_book_outlined,
                        title: 'Cerita di balik kopi',
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(17),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(19),
                          border: Border.all(color: const Color(0xFFECE5DE)),
                        ),
                        child: Text(
                          coffee.description,
                          style: const TextStyle(
                            color: ink,
                            fontSize: 13,
                            height: 1.65,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          const Icon(
                            Icons.bolt_rounded,
                            color: accent,
                            size: 18,
                          ),
                          const SizedBox(width: 7),
                          const Expanded(
                            child: Text(
                              'Intensitas kafein',
                              style: TextStyle(
                                color: ink,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            '${coffee.caffeineLevel}%',
                            style: const TextStyle(
                              color: muted,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: coffee.caffeineLevel / 100,
                          minHeight: 8,
                          backgroundColor: const Color(0xFFE9DED2),
                          color: accent,
                        ),
                      ),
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

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFECE5DE)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFF1E9E0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF76513D), size: 18),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF88776D),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.7,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF33241D),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionHeading({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF76513D), size: 19),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF33241D),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _FlavorChip extends StatelessWidget {
  final String label;

  const _FlavorChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: const Color(0xFFE4D8CC)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF604838),
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
