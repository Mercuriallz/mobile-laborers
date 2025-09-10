import 'dart:async';
import 'package:flutter/foundation.dart';
import "package:flutter/material.dart";
import 'package:go_router/go_router.dart';
import 'package:mobile_laborers/helper/storage.dart';

class BoardingScreen extends StatefulWidget {
  const BoardingScreen({super.key});

  @override
  State<BoardingScreen> createState() => _BoardingState();
}

class _BoardingState extends State<BoardingScreen> {
  Timer? timerCheck;

  checkLogin() async {
    final secureStorage = SecureStorageService();
    final checkLogin = await secureStorage.readBool("login") ?? false;
    if (kDebugMode) {
      print(checkLogin);
    }
    timerCheck = Timer(const Duration(milliseconds: 500), () {
      if (checkLogin == false) {
        // Get.offAll(const LoginPage());
        context.go("/login");
      } else {
        // Get.offAll(BottomMain());
        context.go("/home");
      }
    });
  }

  @override
  void initState() {
    super.initState();

    checkLogin();
  }

  @override
  void dispose() {
    super.dispose();
    timerCheck?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset("assets/images/logo-name.png", fit: BoxFit.contain),
        ],
      )),
    );
  }
}
