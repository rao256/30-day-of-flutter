import 'package:flutter/material.dart';
import 'package:practice/products/products.dart';

class ProductWidget extends StatelessWidget {
  final Item item;

  const ProductWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: Card(
        clipBehavior: Clip.antiAlias,
        surfaceTintColor: const Color.fromARGB(255, 0, 0, 0),
        semanticContainer: false,
        shape: const StadiumBorder(),
        margin: const EdgeInsets.only(bottom: 2),
        child: ListTile(
          onTap: () {},
          visualDensity: VisualDensity.standard,
          leading: Image.network(
            item.image,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.broken_image),
          ),
          title: Text(item.name),
          subtitle: Text(item.desc),
          trailing: Text(
            "\$${item.price.toString()}",
            style: const TextStyle(fontWeight: FontWeight.bold),
            textScaler: const TextScaler.linear(1.5),
          ),
        ),
      ),
    );
  }
}
