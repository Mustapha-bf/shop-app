import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop/models/product.dart';
import 'package:shop/pages/card.dart';
import 'package:shop/pages/home.dart';
import 'package:shop/pages/login.dart';
import 'package:shop/pages/signup.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}


class _MyAppState extends State<MyApp> {
  int selectedPage = 0;

  final List _page = [
    Home(),
    CardPage(product: [],),
  ];

  final List<Product> products = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/login' : (context) => Login(),
        '/home' : (context) => Home(),
        '/card' : (context) => CardPage(product: products,),
        '/main' : (context) => MyApp(),
        '/signup' : (context) => SignUp(),
      },
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _page[selectedPage],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedPage,
          onTap: (index) {
            setState(() {
              selectedPage = index;
            });
          },
          selectedItemColor: const Color.fromARGB(255, 95, 142, 223),
          selectedLabelStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),

          unselectedLabelStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: 'Card',
          ),
        ],
      ),
      ),
    );
  }
}