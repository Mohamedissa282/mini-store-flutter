import 'package:e_commerce/Widget/Home/home_body.dart';
import 'package:e_commerce/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColor,
      appBar: ApBarHome2(),
      body: home_body(),
    );
  }
}

AppBar ApBarHome2() {
  return AppBar(
    elevation: 0,
    backgroundColor: PrimaryColor,
    title: Text(
      "Bienvenu dans notre application",
      style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    centerTitle: false,
    actions: [
      IconButton(
        onPressed: () {},
        icon: Icon(Icons.menu, color: Colors.white),
      ),
    ],
  );
}
