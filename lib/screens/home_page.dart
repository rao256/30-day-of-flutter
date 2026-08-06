import 'package:flutter/material.dart';
import 'package:practice/products/products.dart';
import 'package:practice/widgets/drawar.dart';
import 'package:practice/widgets/product_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Catalog App")),
      body: ListView.builder(
        itemCount: CatalogModel.products.length,
        itemBuilder: (context, index) {
          return ProductWidget(item: CatalogModel.products[index]);
        },
      ),
      drawer: Mydrawar(),
    );
  }
}
