import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shopping/third_screen.dart';

class SecondScreen extends StatelessWidget {

  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Stack(

        children: [


          Image.asset(

            'assets/images/second.jpg',

            width: double.infinity,
            height: double.infinity,

            fit: BoxFit.cover,
          ),


          Padding(

            padding: EdgeInsets.only(
              bottom: 150,
            ),

            child: SizedBox(

              width: double.infinity,

              child: Column(

                mainAxisAlignment:
                MainAxisAlignment.end,

                crossAxisAlignment:
                CrossAxisAlignment.center,

                children: [


                  Image.asset(

                    'assets/images/Group.png',

                    height: 55,
                    width: 55,
                  ),

                  SizedBox(height: 15),


                  Text(

                    "Welcome",

                    style: GoogleFonts.sail(

                      fontSize: 42,

                      color: Colors.white,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),


                  Text(

                    "To Our Store",

                    style: GoogleFonts.sail(

                      fontSize: 48,

                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 20),


                  Text(

                    "Get your groceries in as fast as one hour",

                    textAlign: TextAlign.center,

                    style: GoogleFonts.poppins(

                      fontSize: 14,

                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),


          Align(

            alignment: Alignment.bottomCenter,

            child: Padding(

              padding: EdgeInsets.only(
                bottom: 40,
              ),

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(

                  backgroundColor:
                  Color(0xff53B175),

                  minimumSize: Size(
                    320,
                    65,
                  ),

                  shape: RoundedRectangleBorder(

                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                ),

                onPressed: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (context) =>
                          ThirdScreen(),
                    ),
                  );
                },

                child: Text(

                  "Get Started",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 20,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}