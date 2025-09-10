import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:mobile_laborers/config/env_manager.dart';
import 'package:mobile_laborers/constant/route/app_router.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await EnvManager.initialize();



  runApp(
     MaterialApp.router(
      routerConfig: router,
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('id', 'ID'),
      ],
     
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: false,
      ),
    ),
  );
}