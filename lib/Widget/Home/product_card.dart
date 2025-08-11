import 'package:e_commerce/Modeles/prouduct.dart';
import 'package:e_commerce/constants.dart';
import 'package:flutter/material.dart';

class product_card extends StatelessWidget {
  final int id;
  final Prouduct product;
  final void Function()? onTap;
  const product_card({
    super.key,
    required this.id,
    required this.product,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24, vertical: 0),
      height: 190.0,

      child: InkWell(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: 166.0,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 15),
                    blurRadius: 25,
                    color: Colors.black12,
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0.0,
              left: 0.0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                height: 140.0,
                width: 200.0,

                child: Image.asset(product.image, fit: BoxFit.cover),
              ),
            ),

            Positioned(
              bottom: 0.0,
              right: 0.0,
              child: SizedBox(
                height: 136.0,
                width: size.width - 200,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        product.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(product.subTitle, style: TextStyle(fontSize: 14)),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: DefaultPadding * 1.5,
                        vertical: DefaultPadding / 5,
                      ),

                      decoration: BoxDecoration(
                        color: SecondColor,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Text(
                        "PRIX : 10 euro",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
