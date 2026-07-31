import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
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
                    hint: Text("m"),
                    hintText: null,
                  ),
                ),
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(label: Text("passward")),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    print("hi");
                  },
                  child: Text("login"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
