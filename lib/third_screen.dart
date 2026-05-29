import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shopping/fifth_screen.dart';
import 'package:shopping/fourth_screen.dart';

class ThirdScreen extends StatefulWidget {

  const ThirdScreen({super.key});

  @override
  State<ThirdScreen> createState() =>
      _ThirdScreenState();
}

class _ThirdScreenState
    extends State<ThirdScreen> {

  final TextEditingController
  emailController =
  TextEditingController();

  final TextEditingController
  passwordController =
  TextEditingController();

  final _formKey =
  GlobalKey<FormState>();

  bool isHidden = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Color(0xffFCFCFC),

      body: SafeArea(

        child: Padding(

          padding: EdgeInsets.symmetric(
            horizontal: 25,
          ),

          child: Form(

            key: _formKey,

            child: SingleChildScrollView(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  SizedBox(height: 40),


                  Center(

                    child: Image.asset(

                      'assets/images/Group (1).png',

                      height: 80,
                      width: 80,
                    ),
                  ),

                  SizedBox(height: 80),


                  Text(

                    "Log In",

                    style: GoogleFonts.poppins(

                      fontSize: 30,

                      fontWeight:
                      FontWeight.bold,

                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(

                    "Enter your emails and password",

                    style: GoogleFonts.poppins(

                      fontSize: 16,

                      color: Colors.grey,
                    ),
                  ),

                  SizedBox(height: 40),


                  Text(

                    "Email",

                    style: GoogleFonts.poppins(

                      fontSize: 16,

                      fontWeight:
                      FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 10),

                  TextFormField(

                    controller:
                    emailController,

                    validator: (value) {

                      if(value == null ||
                          value.isEmpty){

                        return
                          "Please enter email";
                      }

                      if(!value.contains("@")){

                        return
                          "Email must contain @";
                      }

                      return null;
                    },

                    decoration:
                    InputDecoration(

                      hintText:
                      "Enter your email",

                      border:
                      OutlineInputBorder(

                        borderRadius:
                        BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  SizedBox(height: 25),


                  Text(

                    "Password",

                    style: GoogleFonts.poppins(

                      fontSize: 16,

                      fontWeight:
                      FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 10),

                  TextFormField(

                    controller:
                    passwordController,

                    obscureText:
                    isHidden,

                    validator: (value) {

                      if(value == null ||
                          value.isEmpty){

                        return
                          "Please enter password";
                      }

                      if(value.length < 8){

                        return
                          "Password must be 8 characters";
                      }

                      if(!value.contains(
                          RegExp(r'[A-Z]'))){

                        return
                          "Add one capital letter";
                      }

                      if(!value.contains(
                          RegExp(r'[0-9]'))){

                        return
                          "Add one number";
                      }

                      return null;
                    },

                    decoration:
                    InputDecoration(

                      hintText:
                      "Enter your password",

                      border:
                      OutlineInputBorder(

                        borderRadius:
                        BorderRadius.circular(15),
                      ),

                      suffixIcon:
                      IconButton(

                        onPressed: () {

                          setState(() {

                            isHidden =
                            !isHidden;
                          });
                        },

                        icon: Icon(

                          isHidden
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 15),


                  Align(

                    alignment:
                    Alignment.centerRight,

                    child: Text(

                      "Forgot Password?",

                      style:
                      GoogleFonts.poppins(

                        fontSize: 14,

                        fontWeight:
                        FontWeight.w500,
                      ),
                    ),
                  ),

                  SizedBox(height: 40),


                  ElevatedButton(

                    style:
                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Color(0xff53B175),

                      minimumSize: Size(
                        double.infinity,
                        65,
                      ),

                      shape:
                      RoundedRectangleBorder(

                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                    ),

                    onPressed: () {

                      if(_formKey
                          .currentState!
                          .validate()){

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (context) =>
                                FifthScreen(),
                          ),
                        );
                      }
                    },

                    child: Text(

                      "Log In",

                      style:
                      GoogleFonts.poppins(

                        fontSize: 20,

                        fontWeight:
                        FontWeight.bold,

                        color: Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(height: 25),


                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: [

                      Text(

                        "Don’t have an account? ",

                        style:
                        GoogleFonts.poppins(
                          fontSize: 14,
                        ),
                      ),

                      GestureDetector(

                        onTap: () {

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder:
                                  (context) =>
                                  FourthScreen(),
                            ),
                          );
                        },

                        child: Text(

                          "Signup",

                          style:
                          GoogleFonts.poppins(

                            fontSize: 14,

                            color:
                            Color(0xff53B175),

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}