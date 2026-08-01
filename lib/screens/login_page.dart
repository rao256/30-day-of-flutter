import 'package:flutter/material.dart';
import 'package:practice/screens/routes.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50),
            Image.asset("assets/images/m.png"),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      label: Text("username"),
                      hint: null,
                      hintText: "name@example.com",
                    ),
                  ),
                  TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(label: Text("passward")),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, MyRoute.homepage);
              },
              child: Text("login"),
            ),
          ],
        ),
      ),
    );
  }
}
