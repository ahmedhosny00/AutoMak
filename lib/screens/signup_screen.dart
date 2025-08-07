import 'package:flutter/material.dart';
import 'package:automak/constants.dart';
import 'package:automak/screens/login_screen.dart';
import 'package:automak/widget/appbar_icon.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(
                height: 50,
              ),
              const Text(
                "Create Account.",
                style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: primaryColor),
              ),
              const SizedBox(
                height: 12.0,
              ),
              SizedBox(
                height: 250,
                width: double.infinity,
                child: Image.asset("assets/images/login&sinup/login1.png"),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppBarIcon(
                      icon: Icons.person,
                      hint: "username",
                    ),
                    SizedBox(
                      height: 12.0,
                    ),
                    AppBarIcon(
                      icon: Icons.email,
                      hint: "email",
                    ),
                    SizedBox(
                      height: 12.0,
                    ),
                    AppBarIcon(
                      icon: Icons.lock,
                      hint: "password",
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20.0,
              ),
              Container(
                height: 50,
                width: 200,
                decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(10)),
                child: const Center(
                  child: Text(
                    "Sign Up",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(
                height: 10.0,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account?",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return const LoginScreen();
                      }));
                    },
                    child: const Text(
                      "Log In",
                      style: TextStyle(fontSize: 20, color: primaryColor),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
