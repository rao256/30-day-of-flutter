import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:practice/products/products.dart';
import 'package:practice/widgets/drawar.dart';
import 'package:practice/widgets/product_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    var catalogjs = await rootBundle.loadString("assets/data/data.json");
    final decodedData = jsonDecode(catalogjs);
    var productData = decodedData["products"];
    print(productData);
  }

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
