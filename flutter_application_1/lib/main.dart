import 'package:flutter/material.dart';
//import 'package:flutter_application_1/home_page.dart';
import 'package:flutter_application_1/converter_page.dart';

void main() {
  runApp(const MyApp());   //MyApp->Constant Object
}

class MyApp extends StatelessWidget {       //implementation of StatelessWidget started
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.fallback(),
      home: ConverterPage(),
      );  

  }
}           //implementation of StatelessWidget ended

