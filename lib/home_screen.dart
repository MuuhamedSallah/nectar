import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shopping/second_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  @override
  void initState() {

    super.initState();

    Timer(

      Duration(seconds: 3),

          () {

        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder: (context) =>
                SecondScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        width: double.infinity,
        height: double.infinity,

        decoration: BoxDecoration(

          image: DecorationImage(

            image: AssetImage(
              'assets/images/home_screen.jpg',
            ),

            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}