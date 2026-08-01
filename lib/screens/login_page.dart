import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool onchangebutton = false;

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
            // ElevatedButton(
            //   onPressed: () {
            //
            //   },
            //   child: Text("login"),
            // ),
            InkWell(
              onTap: () {
                setState(() {
                  onchangebutton = true;
                });
                // Navigator.pushNamed(context, MyRoute.homepage);
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 1000),
                height: 50,
                width: onchangebutton ? 50 : 150,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  // shape: onchangebutton ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(onchangebutton ? 50 : 8),
                ),
                child: onchangebutton
                    ? Icon(Icons.done, color: Colors.white)
                    : Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
