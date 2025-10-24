import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sample_project/modules/home/home_screen/home_screen.dart';

import '../widgets/common_button.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Skip",
                  style: GoogleFonts.josefinSans(
                    color: Color(0xff151111),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 202,
                      width: 133,
                      child: Image.asset("assets/images/Rectangle 119.png"),
                    ),
                    SizedBox(
                      height: 193,
                      width: 161,
                      child: Image.asset("assets/images/Rectangle 120.png"),
                    ),
                  ],
                ),
                Positioned(
                  top: 150,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: 159,
                    width: 260,
                    child: Image.asset("assets/images/Rectangle 128.png"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 120),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Discover\nAmazing",
                style: GoogleFonts.josefinSans(
                  color: Colors.black,
                  fontSize: 38,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Container(
                decoration: BoxDecoration(color: Color(0xffE29132)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  child: Text(
                    "Destinations",
                    style: GoogleFonts.josefinSans(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "We believe traveling around the world shouldn’t be hard.",
              style: GoogleFonts.lato(
                color: Color(0xff151111),
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 05,
              width: 60,
              child: ListView.builder(
                itemCount: 3,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 03),
                    child: Container(
                      height: 01,
                      width: 15,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: index == 0
                            ? Color(0xff005BBF)
                            : Color(0xff005BBF).withOpacity(0.5),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const HomeScreen(),
                  ),
                );
              },
              child: CommonButton(
                text: "Sign in",
                color: Color(0xff005BBF),
                borderColor: Color(0xff005BBF),
                textColor: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            CommonButton(
              text: "Create Account",
              color: Colors.white,
              borderColor: Color(0xff005BBF),
              textColor: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
