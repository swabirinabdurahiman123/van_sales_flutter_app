import 'package:flutter/material.dart';
import 'package:mobiz/dashboardpage.dart';
// import 'dart:convert';
// import 'package:http/http.dart'as http;
import 'package:mobiz/loginpage.dart';
import 'package:mobiz/login_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
          create: (_) => LoginProvider(),
      )
  ],
   child:   const MyApp(),
  ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobiz Sales',
      theme: ThemeData(
        fontFamily: "Sans-Serif",
      ),
      home: Loginpage()
    );
  }
}

