import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:practice/products/products.dart';
import 'package:practice/screens/routes.dart';
import 'package:practice/widgets/drawar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? loadError;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    try {
      var catalogjs = await rootBundle.loadString("assets/data/data.json");
      final decodedData = jsonDecode(catalogjs);
      var productData = decodedData["products"];
      CatalogModel.items = List.from(
        productData,
      ).map<Item>((item) => Item.fromMap(item)).toList();
      loadError = null;
    } catch (e, st) {
      debugPrint("LOAD ERROR: $e");
      debugPrint("$st");
      loadError = e.toString();
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        title: const Text("Catalog App"),
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: (CatalogModel.items.isNotEmpty)
          ? RefreshIndicator(
              color: primary,
              onRefresh: () async => loadData(),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Explore Products",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: isDarkTheme
                                  ? Colors.white
                                  : const Color(0xFF1B1B1B),
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${CatalogModel.items.length} items curated for you",
                            style: TextStyle(
                              fontSize: 13,
                              color: isDarkTheme
                                  ? Colors.grey.shade400
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 18,
                            crossAxisSpacing: 16,
                            childAspectRatio: 0.58,
                          ),
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final item = CatalogModel.items[index];
                        return _ProductCard(
                          item: item,
                          isDarkTheme: isDarkTheme,
                          primary: primary,
                        );
                      }, childCount: CatalogModel.items.length),
                    ),
                  ),
                ],
              ),
            )
          : loadError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      color: Colors.redAccent,
                      size: 40,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Failed to load products",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: isDarkTheme ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      loadError!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: loadData,
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              ),
            )
          : Center(
              child: CircularProgressIndicator.adaptive(
                valueColor: AlwaysStoppedAnimation<Color>(primary),
              ),
            ),
      drawer: Mydrawar(),
    );
  }
}

class _ProductCard extends StatefulWidget {
  const _ProductCard({
    required this.item,
    required this.isDarkTheme,
    required this.primary,
  });

  final Item item;
  final bool isDarkTheme;
  final Color primary;

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool isAddedToCart = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final isDarkTheme = widget.isDarkTheme;
    final primary = widget.primary;

    final cardColor = Theme.of(context).colorScheme.surface;
    final imageBgColor = isDarkTheme
        ? const Color(0xFF262626)
        : const Color(0xFFF2F4F5);
    final textColor = isDarkTheme ? Colors.white : const Color(0xFF1B1B1B);
    final descColor = isDarkTheme ? Colors.grey.shade400 : Colors.grey.shade600;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, MyRoute.detailpage, arguments: item);
        },
        borderRadius: BorderRadius.circular(20),
        splashColor: primary.withValues(alpha: 0.08),
        child: Ink(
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
                spreadRadius: 0,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    ClipRRect(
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
                                width: 22,
                                height: 22,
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
                    Positioned(
                      top: 4,
                      right: 4,
                      child: ValueListenableBuilder<List<Item>>(
                        valueListenable: favoriteItems,
                        builder: (context, favs, _) {
                          final isFav = favs.contains(item);
                          return Material(
                            color: Colors.transparent,
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => toggleFavorite(item),
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color:
                                        (isDarkTheme
                                                ? Colors.black
                                                : Colors.white)
                                            .withValues(alpha: 0.75),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    isFav
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    size: 16,
                                    color: isFav
                                        ? Colors.redAccent
                                        : (isDarkTheme
                                              ? Colors.white70
                                              : Colors.black54),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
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
                        fontSize: 14.5,
                        color: textColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.desc,
                      style: TextStyle(fontSize: 11.5, color: descColor),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "\$${item.price}",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: primary,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              addToCart(item);
                              setState(() => isAddedToCart = true);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Added ${item.name} to cart"),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                              Future.delayed(const Duration(seconds: 2), () {
                                if (mounted) {
                                  setState(() => isAddedToCart = false);
                                }
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              padding: const EdgeInsets.all(9),
                              decoration: BoxDecoration(
                                color: isAddedToCart
                                    ? primary
                                    : primary.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                isAddedToCart
                                    ? Icons.check_rounded
                                    : Icons.add_shopping_cart_rounded,
                                color: isAddedToCart ? Colors.white : primary,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  MyRoute.detailpage,
                                  arguments: item,
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 9,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: primary,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: primary.withValues(alpha: 0.35),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: const Text(
                                  "Buy Now",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
