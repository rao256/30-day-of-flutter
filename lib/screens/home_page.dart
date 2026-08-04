import 'package:flutter/material.dart';
import 'package:practice/widgets/drawar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Catalog App")),
      body: Center(child: Text('data')),
      drawer: Mydrawar(),
    );
  }
}
