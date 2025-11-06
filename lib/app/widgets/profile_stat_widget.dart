import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileStatWidget extends StatelessWidget {
  final String count;
  final String label;

  const ProfileStatWidget({Key? key, required this.count, required this.label})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          count,
          style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(label, style: GoogleFonts.roboto(fontSize: 14)),
      ],
    );
  }
}
