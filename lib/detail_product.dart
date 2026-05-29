import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailProduct extends StatefulWidget {

  final String image;
  final String name;
  final String sub;
  final String price;

  const DetailProduct({

    super.key,

    required this.image,
    required this.name,
    required this.sub,
    required this.price,
  });

  @override
  State<DetailProduct> createState() =>
      _DetailProductState();
}

class _DetailProductState
    extends State<DetailProduct> {

  int quantity = 1;

  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      appBar: AppBar(

        backgroundColor: Colors.white,

        elevation: 0,

        leading: IconButton(

          onPressed: () {

            Navigator.pop(context);
          },

          icon: Icon(

            Icons.arrow_back_ios,

            color: Colors.black,
          ),
        ),

        actions: [

          IconButton(

            onPressed: () {

            },

            icon: Icon(

              Icons.file_upload_outlined,

              color: Colors.black,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [


            Container(

              height: 300,

              width: double.infinity,

              decoration: BoxDecoration(

                color:
                Color(0xffF2F3F2),

                borderRadius:
                BorderRadius.only(

                  bottomLeft:
                  Radius.circular(30),

                  bottomRight:
                  Radius.circular(30),
                ),
              ),

              child: Center(

                child: Image.asset(

                  widget.image,

                  height: 220,
                  width: 220,

                  fit: BoxFit.contain,
                ),
              ),
            ),

            Padding(

              padding: EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [


                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            widget.name,

                            style:
                            GoogleFonts.poppins(

                              fontSize: 28,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(

                            widget.sub,

                            style:
                            GoogleFonts.poppins(

                              color: Colors.grey,

                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),

                      IconButton(

                        onPressed: () {

                          setState(() {

                            isFavorite =
                            !isFavorite;
                          });
                        },

                        icon: Icon(

                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,

                          color:
                          isFavorite
                              ? Colors.red
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),


                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Row(

                        children: [

                          IconButton(

                            onPressed: () {

                              if(quantity > 1){

                                setState(() {

                                  quantity--;
                                });
                              }
                            },

                            icon: Icon(

                              Icons.remove,

                              color: Colors.grey,
                            ),
                          ),

                          Container(

                            padding:
                            EdgeInsets.symmetric(

                              horizontal: 20,
                              vertical: 10,
                            ),

                            decoration:
                            BoxDecoration(

                              border:
                              Border.all(

                                color:
                                Colors.grey.shade300,
                              ),

                              borderRadius:
                              BorderRadius.circular(15),
                            ),

                            child: Text(

                              quantity.toString(),

                              style:
                              GoogleFonts.poppins(

                                fontSize: 18,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          IconButton(

                            onPressed: () {

                              setState(() {

                                quantity++;
                              });
                            },

                            icon: Icon(

                              Icons.add,

                              color:
                              Color(0xff53B175),
                            ),
                          ),
                        ],
                      ),

                      Text(

                        widget.price,

                        style:
                        GoogleFonts.poppins(

                          fontSize: 24,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  Divider(),

                  SizedBox(height: 20),


                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Text(

                        "Product Detail",

                        style:
                        GoogleFonts.poppins(

                          fontSize: 18,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      Icon(
                        Icons.keyboard_arrow_down,
                      ),
                    ],
                  ),

                  SizedBox(height: 15),

                  Text(

                    "${widget.name} is a fresh and healthy product perfect for your daily nutrition.",

                    style:
                    GoogleFonts.poppins(

                      color: Colors.grey,

                      fontSize: 14,

                      height: 1.6,
                    ),
                  ),

                  SizedBox(height: 25),

                  Divider(),

                  SizedBox(height: 20),


                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Text(

                        "Review",

                        style:
                        GoogleFonts.poppins(

                          fontSize: 18,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      Row(

                        children: List.generate(

                          5,

                              (index) => Icon(

                            Icons.star,

                            color: Colors.orange,
                          ),
                        ),
                      ),
                    ],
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

                      ScaffoldMessenger.of(
                          context)
                          .showSnackBar(

                        SnackBar(

                          content: Text(
                            "${widget.name} Added To Basket",
                          ),
                        ),
                      );
                    },

                    child: Text(

                      "Add To Basket",

                      style:
                      GoogleFonts.poppins(

                        fontSize: 20,

                        fontWeight:
                        FontWeight.bold,

                        color: Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}