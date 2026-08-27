import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:practice/products/products.dart';
import 'package:practice/screens/routes.dart';

class _Category {
  final String name;
  final IconData icon;
  final List<String> keywords;
  const _Category(this.name, this.icon, this.keywords);
}

const List<_Category> _categories = [
  _Category("Phones", Icons.smartphone_rounded, [
    "iphone",
    "galaxy",
    "pixel",
    "oneplus",
  ]),
  _Category("Laptops", Icons.laptop_mac_rounded, ["macbook", "imac"]),
  _Category("Gaming", Icons.sports_esports_rounded, [
    "playstation",
    "xbox",
    "nintendo",
    "switch",
  ]),
  _Category("Audio", Icons.headphones_rounded, [
    "airpods",
    "sony wh",
    "bose",
    "jbl",
    "headphones",
    "speaker",
  ]),
  _Category("Wearables", Icons.watch_rounded, ["watch", "fitbit", "garmin"]),
  _Category("Tablets", Icons.tablet_mac_rounded, ["ipad", "galaxy tab"]),
  _Category("Accessories", Icons.cable_rounded, [
    "mouse",
    "keyboard",
    "charger",
    "power",
    "sd",
    "ssd",
  ]),
  _Category("Smart Home", Icons.home_rounded, [
    "echo",
    "nest",
    "ring",
    "hue",
    "roomba",
  ]),
  _Category("Cameras", Icons.camera_alt_rounded, [
    "gopro",
    "dji",
    "canon",
    "sony a7",
  ]),
];

bool _matchesCategory(Item item, _Category category) {
  final name = item.name.toLowerCase();
  return category.keywords.any((k) => name.contains(k));
}

int _countForCategory(_Category category) {
  return CatalogModel.items.where((i) => _matchesCategory(i, category)).length;
}

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).primaryColor;
    final textColor = isDarkTheme ? Colors.white : const Color(0xFF1B1B1B);
    final descColor = isDarkTheme ? Colors.grey.shade400 : Colors.grey.shade600;
    final cardColor = Theme.of(context).colorScheme.surface;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('Categories'), centerTitle: true),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.15,
        ),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final count = _countForCategory(category);

          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CategoryProductsPage(category: category),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isDarkTheme
                        ? Colors.white.withValues(alpha: 0.06)
                        : Colors.black.withValues(alpha: 0.04),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isDarkTheme
                          ? Colors.black.withValues(alpha: 0.3)
                          : Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(category.icon, color: primary, size: 26),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.name,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "$count item${count == 1 ? '' : 's'}",
                          style: TextStyle(fontSize: 12, color: descColor),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class CategoryProductsPage extends StatelessWidget {
  const CategoryProductsPage({super.key, required this.category});

  final _Category category;

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).primaryColor;
    final textColor = isDarkTheme ? Colors.white : const Color(0xFF1B1B1B);
    final descColor = isDarkTheme ? Colors.grey.shade400 : Colors.grey.shade600;
    final cardColor = Theme.of(context).colorScheme.surface;

    final items = CatalogModel.items
        .where((i) => _matchesCategory(i, category))
        .toList();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text(category.name), centerTitle: true),
      body: items.isEmpty
          ? Center(
              child: Text(
                "No products found in ${category.name}",
                style: TextStyle(color: descColor),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.62,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final imageBgColor = isDarkTheme
                    ? const Color(0xFF262626)
                    : const Color(0xFFF2F4F5);

                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        MyRoute.detailpage,
                        arguments: item,
                      );
                    },
                    borderRadius: BorderRadius.circular(20),
                    splashColor: primary.withValues(alpha: 0.08),
                    child: Container(
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isDarkTheme
                              ? Colors.white.withValues(alpha: 0.06)
                              : Colors.black.withValues(alpha: 0.04),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isDarkTheme
                                ? Colors.black.withValues(alpha: 0.35)
                                : Colors.black.withValues(alpha: 0.06),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              child: Container(
                                width: double.infinity,
                                color: imageBgColor,
                                child: Hero(
                                  tag: item.image,
                                  child: CachedNetworkImage(
                                    imageUrl: item.image,
                                    fit: BoxFit.contain,
                                    placeholder: (context, url) => Center(
                                      child: SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: primary,
                                        ),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) => Icon(
                                      Icons.image_not_supported_outlined,
                                      color: descColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    color: textColor,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "\$${item.price}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15,
                                    color: primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
