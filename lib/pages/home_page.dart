import 'package:flutter/material.dart';
import 'package:flutter_apps/data/coffe_data.dart';
import 'package:flutter_apps/models/coffe.dart';
import 'package:flutter_apps/widgets/coffe_card.dart';
import 'package:flutter_apps/widgets/coffe_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _ink = Color(0xFF33241D);
  static const _muted = Color(0xFF88776D);
  static const _accent = Color(0xFF76513D);

  final List<CoffeeItem> coffee = coffeeDexList;
  final Set<CoffeeItem> favorites = {};
  final TextEditingController searchController = TextEditingController();

  bool showFavoritesOnly = false;
  String query = '';
  String selectedRarity = 'Semua';

  late final List<String> rarities = [
    'Semua',
    ...coffee.map((item) => item.rarity).toSet(),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void toggleFavorite(CoffeeItem item) {
    setState(() {
      if (!favorites.remove(item)) {
        favorites.add(item);
      }
    });
  }

  List<CoffeeItem> get displayed {
    final searchTerm = query.trim().toLowerCase();
    return coffee.where((item) {
      final matchesFavorite = !showFavoritesOnly || favorites.contains(item);
      final matchesRarity =
          selectedRarity == 'Semua' || item.rarity == selectedRarity;
      final matchesQuery =
          searchTerm.isEmpty ||
          item.name.toLowerCase().contains(searchTerm) ||
          item.origin.toLowerCase().contains(searchTerm);
      return matchesFavorite && matchesRarity && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final result = displayed;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EF),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final horizontalPadding = constraints.maxWidth > 700
                    ? 30.0
                    : 20.0;
                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    14,
                    horizontalPadding,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE9DED2),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.coffee_rounded,
                              color: _accent,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 11),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'KOPI NUSANTARA',
                                  style: TextStyle(
                                    color: _ink,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.4,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Cerita dari setiap biji',
                                  style: TextStyle(color: _muted, fontSize: 11),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: showFavoritesOnly
                                ? 'Tampilkan semua'
                                : 'Tampilkan favorit',
                            onPressed: () {
                              setState(
                                () => showFavoritesOnly = !showFavoritesOnly,
                              );
                            },
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: showFavoritesOnly
                                  ? const Color(0xFF9D493C)
                                  : _ink,
                            ),
                            icon: Badge(
                              isLabelVisible: favorites.isNotEmpty,
                              label: Text('${favorites.length}'),
                              backgroundColor: const Color(0xFF9D493C),
                              child: Icon(
                                showFavoritesOnly
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        height: 132,
                        padding: const EdgeInsets.fromLTRB(18, 14, 14, 12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF70503D), Color(0xFF3B2A22)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              right: -2,
                              bottom: -16,
                              child: Icon(
                                Icons.coffee_rounded,
                                size: 118,
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  showFavoritesOnly
                                      ? 'Simpan yang\nspesial.'
                                      : 'Temukan rasa\ndari nusantara.',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 21,
                                    height: 1.12,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  showFavoritesOnly
                                      ? 'Koleksi kopi pilihanmu.'
                                      : 'Jelajahi karakter di setiap seduhan.',
                                  style: const TextStyle(
                                    color: Color(0xFFE9DED2),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: searchController,
                        onChanged: (value) => setState(() => query = value),
                        textInputAction: TextInputAction.search,
                        style: const TextStyle(color: _ink, fontSize: 14),
                        decoration: InputDecoration(
                          hintText: 'Cari kopi atau daerah asal',
                          hintStyle: const TextStyle(
                            color: _muted,
                            fontSize: 13,
                          ),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: _accent,
                          ),
                          suffixIcon: query.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Hapus pencarian',
                                  icon: const Icon(Icons.close_rounded),
                                  onPressed: () {
                                    searchController.clear();
                                    setState(() => query = '');
                                  },
                                ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFFECE5DE),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: _accent,
                              width: 1.2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 38,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: rarities.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final rarity = rarities[index];
                            final selected = selectedRarity == rarity;
                            return ChoiceChip(
                              label: Text(rarity),
                              selected: selected,
                              showCheckmark: false,
                              labelStyle: TextStyle(
                                color: selected ? Colors.white : _muted,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                              backgroundColor: Colors.white,
                              selectedColor: _accent,
                              side: BorderSide(
                                color: selected
                                    ? _accent
                                    : const Color(0xFFECE5DE),
                              ),
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 0,
                              ),
                              onSelected: (_) =>
                                  setState(() => selectedRarity = rarity),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Koleksi pilihan',
                              style: TextStyle(
                                color: _ink,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            showFavoritesOnly
                                ? '${result.length} favorit'
                                : '${result.length} kopi',
                            style: const TextStyle(
                              color: _muted,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: result.isEmpty
                            ? _EmptyState(
                                message: showFavoritesOnly && favorites.isEmpty
                                    ? 'Belum ada kopi favorit'
                                    : 'Kopi tidak ditemukan',
                              )
                            : LayoutBuilder(
                                builder: (context, listConstraints) {
                                  if (listConstraints.maxWidth < 560) {
                                    return ListView.separated(
                                      padding: const EdgeInsets.only(
                                        bottom: 20,
                                      ),
                                      itemCount: result.length,
                                      separatorBuilder: (_, _) =>
                                          const SizedBox(height: 9),
                                      itemBuilder: (context, index) {
                                        final item = result[index];
                                        return CoffeeList(
                                          coffee: item,
                                          isFavorite: favorites.contains(item),
                                          onFavoriteTap: () =>
                                              toggleFavorite(item),
                                        );
                                      },
                                    );
                                  }

                                  final columns =
                                      listConstraints.maxWidth >= 900 ? 3 : 2;
                                  return GridView.builder(
                                    padding: const EdgeInsets.only(bottom: 20),
                                    itemCount: result.length,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: columns,
                                          crossAxisSpacing: 14,
                                          mainAxisSpacing: 14,
                                          childAspectRatio: 0.76,
                                        ),
                                    itemBuilder: (context, index) {
                                      final item = result[index];
                                      return CoffeeCard(
                                        coffee: item,
                                        isFavorite: favorites.contains(item),
                                        onFavoriteTap: () =>
                                            toggleFavorite(item),
                                      );
                                    },
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String message;

  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: const BoxDecoration(
              color: Color(0xFFE9DED2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.coffee_outlined,
              size: 30,
              color: Color(0xFF76513D),
            ),
          ),
          const SizedBox(height: 13),
          Text(
            message,
            style: const TextStyle(
              color: Color(0xFF33241D),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Coba ubah kata kunci atau filternya.',
            style: TextStyle(color: Color(0xFF88776D), fontSize: 12),
          ),
        ],
      ),
    );
  }
}
