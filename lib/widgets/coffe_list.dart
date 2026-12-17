import 'package:flutter/material.dart';
import 'package:flutter_apps/models/coffe.dart';
import 'package:flutter_apps/pages/detail_page.dart';
import 'package:flutter_apps/widgets/coffee_artwork.dart';
import 'package:flutter_apps/widgets/type_chip.dart';

class CoffeeList extends StatelessWidget {
  final CoffeeItem coffee;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const CoffeeList({
    super.key,
    required this.coffee,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailPage(coffee: coffee)),
        ),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFECE5DE)),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  width: 72,
                  height: 72,
                  child: CoffeeArtwork(coffee: coffee),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      coffee.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF33241D),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      coffee.origin,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF88776D),
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TypeChip(type: coffee.rarity),
                  ],
                ),
              ),
              IconButton(
                tooltip: isFavorite
                    ? 'Hapus dari favorit'
                    : 'Tambah ke favorit',
                onPressed: onFavoriteTap,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  isFavorite ? Icons.favorite_rounded : Icons.favorite_border,
                  color: isFavorite
                      ? const Color(0xFF9D493C)
                      : const Color(0xFF88776D),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
