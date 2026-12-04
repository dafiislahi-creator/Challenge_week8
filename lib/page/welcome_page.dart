import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:latihan_8/util/rounded_button.dart';
import 'package:flutter_svg/flutter_svg.dart';

late User loggedinUser;

class WelcomeScreen extends StatefulWidget {
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'assets/main_top.png',
              width: 150,
            ),
          ),

          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              'assets/login_bottom.png',
              width: 150,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 50),

                SvgPicture.asset(
                  'assets/chat.svg',
                  height: size.height * 0.35,
                ),

                const SizedBox(height: 20),

                RoundedButton(
                  colour: const Color(0xFF6F35A5),
                  title: 'Log in',
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      'login_screen',
                    );
                  },
                ),

                RoundedButton(
                  colour: const Color(0xFF9674C3),
                  title: 'Register',
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      'register_screen',
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}