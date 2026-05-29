import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shopping/account.dart';
import 'package:shopping/cart.dart';
import 'package:shopping/detail_product.dart';
import 'package:shopping/favourite.dart';

class FifthScreen extends StatefulWidget {

  const FifthScreen({super.key});

  @override
  State<FifthScreen> createState() =>
      _FifthScreenState();
}

class _FifthScreenState
    extends State<FifthScreen> {

  int currentIndex = 0;

  int cartCount = 0;

  List<Map<String,dynamic>>
  favouriteItems = [];

  List<Map<String,dynamic>>
  cartItems = [];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,


      bottomNavigationBar:
      BottomNavigationBar(

        currentIndex:
        currentIndex,

        selectedItemColor:
        Color(0xff53B175),

        unselectedItemColor:
        Colors.black,

        type:
        BottomNavigationBarType.fixed,

        onTap: (index) {

          setState(() {

            currentIndex = index;
          });


          if(index == 2){

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (context) =>

                    Cart(
                      cartItems:
                      cartItems,
                    ),
              ),
            );
          }


          else if(index == 3){

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (context) =>

                    Favourite(

                      favouriteItems:
                      favouriteItems,
                    ),
              ),
            );
          }

          // ACCOUNT
          else if(index == 4){

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (context) =>
                    Account(),
              ),
            );
          }
        },

        items: [

          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: "Shop",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.manage_search),
            label: "Explore",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favourite",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Account",
          ),
        ],
      ),

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(

            padding: EdgeInsets.symmetric(
              horizontal: 20,
            ),

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                SizedBox(height: 15),


                Center(

                  child: Image.asset(

                    'assets/images/Group (1).png',

                    height: 35,
                    width: 35,
                  ),
                ),

                SizedBox(height: 8),


                Row(

                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    Icon(
                      Icons.location_on,
                      size: 18,
                    ),

                    SizedBox(width: 5),

                    Text(

                      "Giza, Egypt",

                      style:
                      GoogleFonts.poppins(

                        fontSize: 18,

                        fontWeight:
                        FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 18),


                TextField(

                  decoration:
                  InputDecoration(

                    filled: true,

                    fillColor:
                    Color(0xffF2F3F2),

                    hintText:
                    "Search Store",

                    prefixIcon:
                    Icon(Icons.search),

                    border:
                    OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(15),

                      borderSide:
                      BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 15),


                Container(

                  height: 115,

                  width: double.infinity,

                  decoration:
                  BoxDecoration(

                    borderRadius:
                    BorderRadius.circular(20),

                    image:
                    DecorationImage(

                      image: AssetImage(
                        'assets/images/banner.jpg',
                      ),

                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: 20),


                sectionTitle(
                  "Exclusive Offer",
                ),

                SizedBox(height: 18),

                SingleChildScrollView(

                  scrollDirection:
                  Axis.horizontal,

                  child: Row(

                    children: [

                      buildProductCard(

                        image:
                        'assets/images/banana.jpg',

                        name:
                        'Organic Bananas',

                        sub:
                        '7pcs, Price',

                        price:
                        'EG 4.99',
                      ),

                      SizedBox(width: 15),

                      buildProductCard(

                        image:
                        'assets/images/red_apple.jpg',

                        name:
                        'Red Apple',

                        sub:
                        '1kg, Price',

                        price:
                        'EG 4.99',
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 25),


                sectionTitle(
                  "Best Selling",
                ),

                SizedBox(height: 18),

                SingleChildScrollView(

                  scrollDirection:
                  Axis.horizontal,

                  child: Row(

                    children: [

                      buildProductCard(

                        image:
                        'assets/images/red_apple.jpg',

                        name:
                        'Red Apple',

                        sub:
                        '1kg, Price',

                        price:
                        'EG 4.99',
                      ),

                      SizedBox(width: 15),

                      buildProductCard(

                        image:
                        'assets/images/pulses.jpg',

                        name:
                        'Pulses',

                        sub:
                        '250gm, Price',

                        price:
                        'EG 4.99',
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 25),


                sectionTitle(
                  "Groceries",
                ),

                SizedBox(height: 18),

                Row(

                  children: [

                    Expanded(

                      child: buildProductCard(

                        image:
                        'assets/images/Broiler Chicken.jpg',

                        name:
                        'Broiler Chicken',

                        sub:
                        '1kg, Price',

                        price:
                        'EG 4.99',
                      ),
                    ),

                    SizedBox(width: 15),

                    Expanded(

                      child: buildProductCard(

                        image:
                        'assets/images/pulses.jpg',

                        name:
                        'Pulses',

                        sub:
                        '250gm, Price',

                        price:
                        'EG 4.99',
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
    );
  }


  Widget sectionTitle(String title){

    return Row(

      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,

      children: [

        Text(

          title,

          style:
          GoogleFonts.poppins(

            fontSize: 24,

            fontWeight:
            FontWeight.bold,
          ),
        ),

        Text(

          "See all",

          style:
          GoogleFonts.poppins(

            color:
            Color(0xff53B175),

            fontWeight:
            FontWeight.w500,
          ),
        ),
      ],
    );
  }


  Widget buildProductCard({

    required String image,
    required String name,
    required String sub,
    required String price,
  }) {

    return GestureDetector(

      onTap: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (context) =>

                DetailProduct(

                  image: image,

                  name: name,

                  sub: sub,

                  price: price,
                ),
          ),
        );
      },

      child: Container(

        width: 170,

        padding: EdgeInsets.all(15),

        decoration: BoxDecoration(

          border:
          Border.all(
            color: Colors.grey.shade300,
          ),

          borderRadius:
          BorderRadius.circular(20),
        ),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Center(

              child: Image.asset(

                image,

                height: 90,
                width: 90,

                fit: BoxFit.contain,
              ),
            ),

            SizedBox(height: 15),

            Text(

              name,

              style:
              GoogleFonts.poppins(

                fontWeight:
                FontWeight.bold,

                fontSize: 16,
              ),
            ),

            SizedBox(height: 5),

            Text(

              sub,

              style:
              GoogleFonts.poppins(

                color: Colors.grey,

                fontSize: 13,
              ),
            ),

            SizedBox(height: 10),


            Align(

              alignment:
              Alignment.centerRight,

              child: IconButton(

                onPressed: () {

                  setState(() {

                    favouriteItems.add({

                      "image": image,
                      "name": name,
                      "sub": sub,
                      "price": price,
                    });
                  });

                  ScaffoldMessenger.of(
                      context)
                      .showSnackBar(

                    SnackBar(

                      content: Text(
                        "$name Added To Favourite",
                      ),
                    ),
                  );
                },

                icon: Icon(

                  Icons.favorite_border,

                  color: Colors.red,
                ),
              ),
            ),


            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                Text(

                  price,

                  style:
                  GoogleFonts.poppins(

                    fontSize: 18,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                GestureDetector(

                  onTap: () {

                    setState(() {

                      cartCount++;

                      cartItems.add({

                        "image": image,
                        "name": name,
                        "sub": sub,
                        "price": price,
                        "quantity": 1,
                      });
                    });

                    ScaffoldMessenger.of(
                        context)
                        .showSnackBar(

                      SnackBar(

                        content: Text(
                          "$name Added To Cart",
                        ),
                      ),
                    );
                  },

                  child: Container(

                    height: 45,
                    width: 45,

                    decoration:
                    BoxDecoration(

                      color:
                      Color(0xff53B175),

                      borderRadius:
                      BorderRadius.circular(15),
                    ),

                    child: Icon(

                      Icons.add,

                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}