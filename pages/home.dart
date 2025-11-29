import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop/components/product_tile.dart';
import 'package:shop/models/pants.dart';
import 'package:shop/models/product.dart';
import 'package:shop/models/shirts.dart';
import 'package:shop/models/shoes.dart';
import 'package:shop/pages/details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color.fromARGB(255, 172, 255, 230),
      appBar: AppBar(
        // backgroundColor: const Color.fromARGB(255, 135, 157, 169),
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: CircleBorder(),
                ),
                child: Icon(
                  Icons.grid_view,
                  color: const Color.fromARGB(255, 95, 142, 223),
                ),
              ),

              Text(
                "Shop",
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/login');
                },
                style: ElevatedButton.styleFrom(shape: CircleBorder()),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Image.asset(
                    'lib/assets/images/pfp.jpg',
                    height: 35,
                    width: 35,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.only(left: 10, right: 10),
                      child: Row(
                        children: [
                          Icon(Icons.search, color: Colors.blueGrey),
                          Container(
                            width: 210,
                            margin: EdgeInsets.only(left: 10),
                            child: TextField(
                              decoration: InputDecoration(
                                border: InputBorder.none,
                              ),
                              style: GoogleFonts.inter(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      margin: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 30),
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            95,
                            142,
                            223,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        onPressed: () {},
                        child: Icon(Icons.tune, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Container(
                  height: 160,
                  width: 300,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 95, 142, 223),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 10),
                    ],
                  ),
                  margin: EdgeInsets.only(right: 25, top: 20, bottom: 20),
                  child: Row(
                    children: [
                      Image.asset("lib/assets/images/welcome.png", height: 140),

                      Text(
                        "Welcome to this shop \n I hope you enjoy !",
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(pants.length, (index) {
                    final product = pants[index];

                    return ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            padding: EdgeInsets.zero,
                            elevation: 0,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                          ).copyWith(
                            overlayColor: WidgetStateProperty.all(
                              Colors.transparent,
                            ),
                          ),
                      onPressed: () async {
                        bool? wasFav = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Details(product: product, index: index),
                          ),
                        );

                        if (wasFav != null) {
                          setState(() {
                            pants[index].fav = wasFav;
                          });
                        }
                      },
                      child: SizedBox(
                        width: 200,
                        height: 230,
                        child: ProductTile(product: product),
                      ),
                    );
                  }),
                ),
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(shoes.length, (index) {
                    Product product = shoes[index];

                    return ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            padding: EdgeInsets.zero,
                            elevation: 0,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                          ).copyWith(
                            overlayColor: WidgetStateProperty.all(
                              Colors.transparent,
                            ),
                          ),
                      onPressed: () async {
                        Product? updatedProduct = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Details(product: product, index: index),
                          ),
                        );

                        if (updatedProduct != null) {
                          setState(() {
                            shoes[index] = updatedProduct;
                          });
                        }
                      },
                      child: SizedBox(
                        width: 200,
                        height: 230,
                        child: ProductTile(product: product),
                      ),
                    );
                  }),
                ),
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(shirts.length, (index) {
                    final shirt = shirts[index];

                    return ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            padding: EdgeInsets.zero,
                            elevation: 0,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                          ).copyWith(
                            overlayColor: WidgetStateProperty.all(
                              Colors.transparent,
                            ),
                          ),
                      onPressed: () async {
                        bool? wasFav = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Details(product: shirt, index: index),
                          ),
                        );

                        if (wasFav != null) {
                          setState(() {
                            shirts[index].fav = wasFav;
                          });
                        }
                      },
                      child: SizedBox(
                        width: 200,
                        height: 230,
                        child: ProductTile(product: shirt),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
