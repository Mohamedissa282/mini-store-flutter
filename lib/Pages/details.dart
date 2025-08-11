import 'package:e_commerce/Modeles/prouduct.dart';
import 'package:e_commerce/constants.dart';
import 'package:flutter/material.dart';

class details extends StatelessWidget {
  final Prouduct prouduct;
  const details({super.key, required this.prouduct});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: PrimaryColor,
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50),
                bottomRight: Radius.circular(50),
              ),
            ),
            height: 480,
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: Icon(Icons.arrow_back, color: Colors.black),
                      ),
                      Text(
                        "Retour",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 36,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Container(
                      margin: EdgeInsets.only(top: 85),
                      color: Colors.white,
                      height: size.width * 0.8,
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: myBackgroundColor,
                              shape: BoxShape.circle,
                            ),
                            height: size.width * 0.7,
                            width: size.width * 0.7,
                          ),

                          Positioned(
                            top: -30,
                            right: 0,
                            left: 0,
                            child: Image.asset(
                              prouduct.image,
                              height: size.width * 0.75,
                              width: size.width * 0.75,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 11),
          Padding(
            padding: const EdgeInsets.only(left: 11),
            child: Text(
              prouduct.description,
              style: TextStyle(color: myBackgroundColor, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}
