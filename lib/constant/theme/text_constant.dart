import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_laborers/constant/theme/color_constant.dart';

class TextConfig {
  static const TextStyle fontHeadline = TextStyle(fontSize: 18);

  static TextStyle loginHeader = TextStyle(
    fontFamily: GoogleFonts.poppins().fontFamily,
    color: ColorConstant.loginHeader,
    fontSize: 20,
    fontWeight: FontWeight.w600
  );

  static TextStyle forgotPassword = TextStyle(
    fontFamily: GoogleFonts.poppins().fontFamily,
    color: ColorConstant.loginHeader,
    fontSize: 16,
    fontWeight: FontWeight.w600
  );

  static TextStyle standardText = TextStyle(
    fontFamily: GoogleFonts.poppins().fontFamily,
    color: ColorConstant.standarTet,
    fontSize: 16,
    fontWeight: FontWeight.w600
  );


}
