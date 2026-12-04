import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:latihan_8/util/rounded_button.dart';

late User loggedinUser;

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _auth = FirebaseAuth.instance;

  void initState() {
    super.initState();
    getCurrentUser();
  }

  void getCurrentUser() async {
    try {
      final user = await _auth.currentUser;

      if (user != null) {
        loggedinUser = user;
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: GestureDetector(
              onTap: () {
                _auth.signOut();
                Navigator.pop(context, 'login_page');
              },
              child: const Icon(
                Icons.power_settings_new,
                size: 26.0,
              ),
            ),
          ),
        ],
        title: Text('Home Page'),
        backgroundColor: Color(0xFF6F35A5),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                "Welcome to Goal Tracker!",
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              RoundedButton(
                colour: Color(0xFF6F35A5),
                title: 'To Do List',
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    'data_todo',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}