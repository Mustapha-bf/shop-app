import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(200),
        child: AppBar(
          toolbarHeight: 200,
          backgroundColor: Colors.blue,
          automaticallyImplyLeading: false,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(40),
              bottomLeft: Radius.circular(40),
            )
          ),
          title: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/main');
                  },
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    fixedSize: Size(35, 35)
                  ),
                  child: Icon(Icons.arrow_back_ios,
                  color: const Color.fromARGB(255, 95, 142, 223),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: Image.asset('lib/assets/images/shop icon.png',
                    height: 150,
                  ),
                ),
            
              ],
            ),

        ),
      ),

      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 20, bottom: 20),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(left: 50, right: 50, top: 20),
                padding: EdgeInsets.only(left: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.mail,
                      color: const Color.fromARGB(255, 95, 142, 223),
                    ),
                
                    Container(
                      width: 210,
                      margin: EdgeInsets.only(left: 10),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'gmail',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        
              Container(
                margin: EdgeInsets.only(left: 50, right: 50, top: 20),
                padding: EdgeInsets.only(left: 10),
                decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                        ),
                      ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.person,
                      color: const Color.fromARGB(255, 95, 142, 223),
                    ),
                    Container(
                      width: 210,
                      margin: EdgeInsets.only(left: 10),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'username',
                          border: InputBorder.none,
                        ),
                        style: GoogleFonts.inter(),
                      ),
                    ),
                  ],
                ),
              ),
        
              Container(
                margin: EdgeInsets.only(left: 50, right: 50, top: 20),
                padding: EdgeInsets.only(left: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.key,
                      color: const Color.fromARGB(255, 95, 142, 223),
                    ),
                
                    Container(
                      width: 210,
                      margin: EdgeInsets.only(left: 10),
                      child: TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'password',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        
              Container(
                margin: EdgeInsets.only(left: 50, right: 50, top: 20),
                padding: EdgeInsets.only(left: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.key,
                      color: const Color.fromARGB(255, 95, 142, 223),
                    ),
                
                    Container(
                      width: 210,
                      margin: EdgeInsets.only(left: 10),
                      child: TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'confirm password',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/main');
                },
                
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero)
                ).copyWith(
                  overlayColor: WidgetStateProperty.all(Colors.transparent),
                ),
        
                child: Container (
                  margin: EdgeInsets.only(left: 80, right: 80, top: 20),
                  padding: EdgeInsets.only(top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 95, 142, 223),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text("Sign Up",
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
        
              Container(
                margin: EdgeInsets.only(left: 80, top: 10),
                child: Row(
                  children: [
                    Text("Already have an Account? ",
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    ElevatedButton(onPressed: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      padding: EdgeInsets.zero,
                    ).copyWith(
                      overlayColor: WidgetStateProperty.all(Colors.transparent),
                    ),
                    child: Text("Login",
                        style: GoogleFonts.inter(
                          color: const Color.fromARGB(255, 95, 142, 223),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                          decorationColor: const Color.fromARGB(255, 95, 142, 223),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        
              Container(
                margin: EdgeInsets.only(left: 50, right: 50, top: 10),
                padding: EdgeInsets.only(top:10, bottom: 10, left: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                    ),
                  ],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Image.asset('lib/assets/images/google.png',
                      height: 30,
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 10),
                      child: Text("Continue with Google",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        
              Container(
                margin: EdgeInsets.only(left: 50, right: 50, top: 20),
                padding: EdgeInsets.only(top:10, bottom: 10, left: 10),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 29, 86, 220),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                    ),
                  ],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(Icons.facebook,
                      color: Colors.white,
                      size: 35,
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 10),
                      child: Text("Continue with Facebook",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    
    );
  }
}