import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop/models/product.dart';
import 'package:shop/models/cart.dart';
import 'package:shop/pages/details.dart';

class CardPage extends StatefulWidget {
  final List<Product> product;
  const CardPage({super.key, required this.product});

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
                "Card",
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

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];
                return ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                            builder: (context) =>
                                Details(product: item, index: index,),
                          ),);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    elevation: 0,
                  ).copyWith(
                    overlayColor: WidgetStateProperty.all(Colors.transparent),
                  ),
                  child: Container(
                    height: 120,
                    padding: EdgeInsets.only(bottom: 15),
                    margin: EdgeInsets.only(left: 25, right: 25, top: 15, bottom: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 10),
                      ],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      title: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            height: 100,
                            width: 80,
                            child: Image.asset(
                              item.path,
                              height: 100,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    item.name,
                                    style: GoogleFonts.inter(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                  
                                Container(
                                  height: 65,
                                  width: 130,
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    item.description,
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.normal,
                                      color: const Color.fromARGB(255, 87, 87, 87),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                  
                          Spacer(),
                  
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    cart.remove(item);
                                    item.fav = false;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  iconColor: Colors.white,
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    95,
                                    142,
                                    223,
                                  ),
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(10),
                                ),
                                child: Icon(Icons.favorite, size: 20),
                              ),
                  
                              Text(
                                item.price,
                                style: GoogleFonts.inter(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
