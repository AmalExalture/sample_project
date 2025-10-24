import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    required this.color,
    required this.text,
    required this.borderColor,
    required this.textColor,
  });
  final Color color;
  final String text;
  final Color borderColor;
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 287,
        height: 43,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: color,
          border: Border.all(color: borderColor),
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.lato(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
