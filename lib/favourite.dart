import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Favourite extends StatefulWidget {

  final List<Map<String,dynamic>>
  favouriteItems;

  const Favourite({

    super.key,

    required this.favouriteItems,
  });

  @override
  State<Favourite> createState() =>
      _FavouriteState();
}

class _FavouriteState
    extends State<Favourite> {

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

          "Favourite",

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
      widget.favouriteItems.isEmpty

          ? Center(

        child: Text(

          "No Favourite Items Yet",

          style:
          GoogleFonts.poppins(

            fontSize: 18,

            fontWeight:
            FontWeight.w500,
          ),
        ),
      )

          : ListView.separated(

        padding: EdgeInsets.all(20),

        itemCount:
        widget.favouriteItems.length,

        separatorBuilder:
            (context,index){

          return Divider(
            height: 30,
          );
        },

        itemBuilder:
            (context,index){

          final item =
          widget.favouriteItems[index];

          return Row(

            children: [


              Image.asset(

                item["image"],

                height: 70,
                width: 70,

                fit: BoxFit.contain,
              ),

              SizedBox(width: 15),


              Expanded(

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(

                      item["name"],

                      style:
                      GoogleFonts.poppins(

                        fontSize: 17,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(

                      item["sub"],

                      style:
                      GoogleFonts.poppins(

                        color:
                        Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),


              Text(

                item["price"],

                style:
                GoogleFonts.poppins(

                  fontSize: 16,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              SizedBox(width: 10),

              GestureDetector(

                onTap: () {

                  setState(() {

                    widget.favouriteItems
                        .removeAt(index);
                  });
                },

                child: Icon(

                  Icons.favorite,

                  color: Colors.red,
                ),
              ),
            ],
          );
        },
      ),

      bottomNavigationBar:
      widget.favouriteItems.isEmpty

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
                  "All Items Added To Cart",
                ),
              ),
            );
          },

          child: Text(

            "Add All To Cart",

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