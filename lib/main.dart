import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/one_page_home.dart';
import 'theme/brand_theme.dart';

void main() => runApp(const BoAungDinApp());

class BoAungDinApp extends StatelessWidget {
  const BoAungDinApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'BoAungDin | Technology & Solar Solutions',
    debugShowCheckedModeBanner: false,
    theme: BrandTheme.dark.copyWith(
      textTheme: GoogleFonts.interTextTheme(BrandTheme.dark.textTheme),
    ),
    home: const OnePageHome(),
  );
}
