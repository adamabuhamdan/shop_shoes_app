import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final double price;
  final String image;
  final Color BackgoundColor;
  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.BackgoundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: BackgoundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: Theme.of(context).textTheme.titleMedium),
            SizedBox(height: 5),
            Text('\$$price', style: Theme.of(context).textTheme.titleSmall),
            SizedBox(height: 5),
            Center(child: Image(image: AssetImage(image), height: 175)),
          ],
        ),
      ),
    );
  }
}
