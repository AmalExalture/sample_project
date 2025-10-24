import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/category_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final List<Widget> children = [
    Center(child: Text('Home')),
    Center(child: Text('Chat')),
    Center(child: Text('Schedule')),
    Center(child: Text('Saved')),
    Center(child: Text('Profile')),
  ];

  void onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Image.asset("assets/images/IMG_2635 1.png"),
            ),
            SizedBox(width: 10),
            Text(
              "Hi, SheftyDesign",
              style: GoogleFonts.lato(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  offset: Offset(0, 1),
                  spreadRadius: 1,
                  blurRadius: 01,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset("assets/images/setting.png"),
            ),
          ),
          SizedBox(width: 10),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  offset: Offset(0, 1),
                  spreadRadius: 1,
                  blurRadius: 01,
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 3,
                  right: 3,
                  child: Container(
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xff005BBF),
                    ),
                    child: Center(
                      child: Text(
                        "5",
                        style: GoogleFonts.lato(
                          fontSize: 6,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset("assets/images/Group 107.png"),
                ),
              ],
            ),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Explore Amazing",
              style: GoogleFonts.lato(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 24,
              ),
            ),
            Text(
              "Destinations !",
              style: GoogleFonts.lato(
                color: Color(0xffE29132),
                fontWeight: FontWeight.w600,
                fontSize: 24,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.73,
                  child: SearchBar(
                    leading: Icon(Icons.search, color: Colors.grey.shade400),
                    hintText: "Search",
                    backgroundColor: WidgetStatePropertyAll(Colors.white),
                    shadowColor: WidgetStatePropertyAll(Colors.white),
                    hintStyle: WidgetStatePropertyAll(
                      GoogleFonts.lato(
                        color: Colors.grey.shade500,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    elevation: WidgetStatePropertyAll(0),
                    side: WidgetStatePropertyAll(
                      BorderSide(color: Color(0xff005BBF)),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        offset: Offset(0, 1),
                        spreadRadius: 1,
                        blurRadius: 01,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Image.asset("assets/images/Vector.png"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "Where would you like to visit?",
              style: GoogleFonts.lato(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Column(
                      children: [
                        Container(
                          height: 59,
                          width: 59,
                          decoration: BoxDecoration(shape: BoxShape.circle),
                          child: Image.asset("assets/images/IMG_2635 2.png"),
                        ),
                        Text(
                          "Abuja",
                          style: GoogleFonts.lato(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Popular Destinations",
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                Text(
                  "See all",
                  style: GoogleFonts.lato(
                    color: Color(0xff005BBF),
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 200,
              child: ListView.builder(
                itemCount: 3,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Stack(
                      children: [
                        Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Image.asset("assets/images/Background.png"),
                        ),
                        Positioned(
                          right: 10,
                          top: 20,
                          child: Container(
                            width: 25,
                            height: 25,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(08),
                              color: Colors.white,
                            ),
                            child: Transform.rotate(
                              angle: 180 * math.pi / 100,
                              child: Icon(
                                Icons.arrow_forward,
                                size: 15,
                                color: Color(0xff005BBF).withOpacity(0.5),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 10,
                          right: 10,
                          bottom: 10,
                          child: Container(
                            width: 174,
                            height: 56,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.black.withOpacity(0.3),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 05,
                                horizontal: 10,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "The Nautilus Maldives",
                                    style: GoogleFonts.lato(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        size: 10,
                                        color: Colors.white,
                                      ),
                                      Text(
                                        "The Nautilus Maldives, Baa Atoll",
                                        style: GoogleFonts.lato(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 9,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/Star Submit Review.png",
                                      ),
                                      SizedBox(width: 05),
                                      Text(
                                        "4.5",
                                        style: GoogleFonts.lato(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 9,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Choose Category",
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                Text(
                  "See all",
                  style: GoogleFonts.lato(
                    color: Color(0xff005BBF),
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CategoryWidget(
                  text: "Beach",
                  icon: "assets/images/image 1648.png",
                ),
                CategoryWidget(
                  text: "Mountain",
                  icon:
                      "assets/images/d70777aa5ec41f9ce871a60ff928323985e5e845.png",
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: _currentIndex,
        onTap: onTabTapped,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Icon.png", color: Colors.black),
            label: 'Home',
            activeIcon: Image.asset(
              "assets/images/Icon.png",
              color: Color(0xff005BBF),
            ),
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/IconView.png"),
            label: 'Chat',
            activeIcon: Image.asset(
              "assets/images/IconView.png",
              color: Color(0xff005BBF),
            ),
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/calendar.png"),
            label: 'Schedule',
            activeIcon: Image.asset(
              "assets/images/calendar.png",
              color: Color(0xff005BBF),
            ),
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Icon (1).png"),
            label: 'Saved',
            activeIcon: Image.asset(
              "assets/images/Icon (1).png",
              color: Color(0xff005BBF),
            ),
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Icon (2).png"),
            label: 'Profile',
            activeIcon: Image.asset(
              "assets/images/Icon (2).png",
              color: Color(0xff005BBF),
            ),
          ),
        ],
      ),
    );
  }
}
