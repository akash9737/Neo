import 'dart:async';
import 'package:flutter_svg/flutter_svg.dart'; // <-- Add this import
import 'package:flutter/material.dart';
import 'package:neo/auth_gate.dart'; // Import the new AuthGate
import 'package:neo/main.dart';


class splashscreen extends StatefulWidget {
  @override
  State<splashscreen> createState() => _splashscreenState();
}

class _splashscreenState extends State<splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          // THIS IS THE ONLY LINE THAT CHANGES
          builder: (context) => StockMarketHomePage(isDarkMode:  true), // Navigate to the AuthGate
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // The UI of your splash screen does not need to change
    return Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("All Things Finance",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 28,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "  Stocks  •  Mutual Funds  • Sip  ",
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ],
              ),

              Container(

                height: 550,
                width: 550,
                child: Image.asset("assets/images/Groww1.png"),
              ),

              Wrap(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Text("Neo",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 28,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                ],
                spacing: 8.0,
              )
            ],
          ),
        )
    );
  }
}

