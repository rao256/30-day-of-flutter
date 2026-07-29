import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("sasa")),
      body: Center(child: Text('da')),
      drawer: Drawer(),
      backgroundColor: Color.fromARGB(0, 2, 2, 241),
    );
  }
}
