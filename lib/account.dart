import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Account extends StatefulWidget {

  const Account({super.key});

  @override
  State<Account> createState() =>
      _AccountState();
}

class _AccountState
    extends State<Account> {

  bool notifications = true;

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

          "Account",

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

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          children: [


            Row(

              children: [

                CircleAvatar(

                  radius: 40,

                  backgroundColor:
                  Color(0xff53B175),

                  child: Icon(

                    Icons.person,

                    color: Colors.white,

                    size: 45,
                  ),
                ),

                SizedBox(width: 15),

                Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(

                      "Mohamed Sallah",

                      style:
                      GoogleFonts.poppins(

                        fontSize: 22,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(

                      "mohamed@gmail.com",

                      style:
                      GoogleFonts.poppins(

                        color: Colors.grey,

                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 35),

            Divider(),


            buildItem(

              icon:
              Icons.shopping_bag_outlined,

              title:
              "Orders",
            ),

            Divider(),


            buildItem(

              icon:
              Icons.person_outline,

              title:
              "My Details",
            ),

            Divider(),


            buildItem(

              icon:
              Icons.location_on_outlined,

              title:
              "Delivery Address",
            ),

            Divider(),


            buildItem(

              icon:
              Icons.credit_card_outlined,

              title:
              "Payment Methods",
            ),

            Divider(),


            buildItem(

              icon:
              Icons.local_offer_outlined,

              title:
              "Promo Card",
            ),

            Divider(),


            Row(

              children: [

                Icon(

                  Icons.notifications_none,

                  size: 28,
                ),

                SizedBox(width: 15),

                Expanded(

                  child: Text(

                    "Notifications",

                    style:
                    GoogleFonts.poppins(

                      fontSize: 17,

                      fontWeight:
                      FontWeight.w500,
                    ),
                  ),
                ),

                Switch(

                  activeColor:
                  Color(0xff53B175),

                  value:
                  notifications,

                  onChanged: (value) {

                    setState(() {

                      notifications =
                          value;
                    });
                  },
                ),
              ],
            ),

            Divider(),


            buildItem(

              icon:
              Icons.help_outline,

              title:
              "Help",
            ),

            Divider(),


            buildItem(

              icon:
              Icons.info_outline,

              title:
              "About",
            ),

            Spacer(),


            ElevatedButton(

              style:
              ElevatedButton.styleFrom(

                backgroundColor:
                Color(0xffF2F3F2),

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

                Navigator.pop(context);
              },

              child: Row(

                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  Icon(

                    Icons.logout,

                    color:
                    Color(0xff53B175),
                  ),

                  SizedBox(width: 10),

                  Text(

                    "Log Out",

                    style:
                    GoogleFonts.poppins(

                      fontSize: 18,

                      fontWeight:
                      FontWeight.bold,

                      color:
                      Color(0xff53B175),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget buildItem({

    required IconData icon,
    required String title,
  }) {

    return ListTile(

      contentPadding:
      EdgeInsets.zero,

      leading: Icon(
        icon,
      ),

      title: Text(

        title,

        style:
        GoogleFonts.poppins(

          fontSize: 17,

          fontWeight:
          FontWeight.w500,
        ),
      ),

      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),

      onTap: () {

        ScaffoldMessenger.of(
            context)
            .showSnackBar(

          SnackBar(

            content: Text(
              "$title Clicked",
            ),
          ),
        );
      },
    );
  }
}