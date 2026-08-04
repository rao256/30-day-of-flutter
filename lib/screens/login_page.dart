import 'package:flutter/material.dart';
import 'routes.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool onchangebutton = false;
  final _fromkey = GlobalKey<FormState>();
  movetohomepage(BuildContext context) async {
    if (_fromkey.currentState!.validate()) {
      setState(() {
        onchangebutton = true;
      });
      await Future.delayed(Duration(seconds: 1));
      await Navigator.pushNamed(context, MyRoute.homepage);
      setState(() {
        onchangebutton = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50),
            Image.asset("assets/images/login.png"),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _fromkey,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        label: Text("username"),
                        hint: null,
                        hintText: "name@example.com",
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "username cannot be empty";
                        } else {
                          return null;
                        }
                      },
                    ),
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(label: Text("password")),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "password cannot be empty";
                        } else if (value.length < 8) {
                          return "password must be at least 8 character";
                        } else {
                          return null;
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            Material(
              color: Color(0xFF004D40),
              borderRadius: BorderRadius.circular(onchangebutton ? 50 : 8),
              child: InkWell(
                onTap: () async => movetohomepage(context),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  height: 50,
                  width: onchangebutton ? 50 : 150,
                  alignment: Alignment.center,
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
            ),
          ],
        ),
      ),
    );
  }
}
