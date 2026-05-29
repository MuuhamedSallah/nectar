import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Cart extends StatefulWidget {

  final List<Map<String,dynamic>>
  cartItems;

  const Cart({

    super.key,

    required this.cartItems,
  });

  @override
  State<Cart> createState() =>
      _CartState();
}

class _CartState
    extends State<Cart> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Colors.white,

      appBar: AppBar(

        backgroundColor:
        Colors.white,

        elevation: 0,

        centerTitle: true,

        title: Text(

          "My Cart",

          style:
          GoogleFonts.poppins(

            color: Colors.black,

            fontWeight:
            FontWeight.bold,
          ),
        ),

        iconTheme:
        IconThemeData(
          color: Colors.black,
        ),
      ),

      body:
      widget.cartItems.isEmpty

          ? Center(

        child: Text(

          "Cart Is Empty",

          style:
          GoogleFonts.poppins(

            fontSize: 20,

            fontWeight:
            FontWeight.w500,
          ),
        ),
      )

          : ListView.separated(

        padding: EdgeInsets.all(20),

        itemCount:
        widget.cartItems.length,

        separatorBuilder:
            (context,index){

          return Divider(
            height: 30,
          );
        },

        itemBuilder:
            (context,index){

          final item =
          widget.cartItems[index];

          return Row(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [


              Image.asset(

                item["image"],

                height: 90,
                width: 90,

                fit: BoxFit.contain,
              ),

              SizedBox(width: 15),


              Expanded(

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                      children: [

                        Expanded(

                          child: Text(

                            item["name"],

                            style:
                            GoogleFonts.poppins(

                              fontSize: 17,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),

                        GestureDetector(

                          onTap: () {

                            setState(() {

                              widget.cartItems
                                  .removeAt(index);
                            });
                          },

                          child: Icon(

                            Icons.close,

                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 5),

                    Text(

                      item["sub"],

                      style:
                      GoogleFonts.poppins(

                        color: Colors.grey,
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                      children: [


                        Row(

                          children: [

                            GestureDetector(

                              onTap: () {

                                if(item["quantity"] > 1){

                                  setState(() {

                                    item["quantity"]--;
                                  });
                                }
                              },

                              child: Container(

                                height: 40,
                                width: 40,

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

                                child: Icon(
                                  Icons.remove,
                                ),
                              ),
                            ),

                            SizedBox(width: 15),

                            Text(

                              item["quantity"]
                                  .toString(),

                              style:
                              GoogleFonts.poppins(

                                fontSize: 18,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            SizedBox(width: 15),

                            GestureDetector(

                              onTap: () {

                                setState(() {

                                  item["quantity"]++;
                                });
                              },

                              child: Container(

                                height: 40,
                                width: 40,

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

                                child: Icon(

                                  Icons.add,

                                  color:
                                  Color(0xff53B175),
                                ),
                              ),
                            ),
                          ],
                        ),

                        // PRICE
                        Text(

                          item["price"],

                          style:
                          GoogleFonts.poppins(

                            fontSize: 18,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),

      bottomNavigationBar:
      widget.cartItems.isEmpty

          ? null

          : Padding(

        padding: EdgeInsets.all(20),

        child: ElevatedButton(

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
                  "Checkout Success",
                ),
              ),
            );
          },

          child: Text(

            "Go To Checkout",

            style:
            GoogleFonts.poppins(

              fontSize: 20,

              fontWeight:
              FontWeight.bold,

              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}