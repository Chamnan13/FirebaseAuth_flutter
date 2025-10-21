import 'package:firebase_3_5/common/styles/colors.dart';
import 'package:firebase_3_5/common/styles/text_style.dart';
import 'package:firebase_3_5/common/widgets/counter_qty.dart';
import 'package:firebase_3_5/utils/keys/typography.dart';
import 'package:flutter/material.dart';

class VerticalCard extends StatelessWidget {
  const VerticalCard({super.key});

  @override
  Widget build(BuildContext context) {
    const String src =
        'assets/png/front-coffee.png'; // replace with your image source
    const String name = 'Coffee name';
    const double price = 3.15;
    const int qty = 2;
    return Container(
      decoration: BoxDecoration(
        color: AppColor.light,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // image
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                src,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // title and price and qty
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // name
                Text(name, style: textStyle(fontFamily: Typographys.light)),
                const SizedBox(height: 4),
                // price
                Text(
                  "\$ $price",
                  style: textStyle(fontFamily: Typographys.semiBold),
                ),
                const SizedBox(height: 12),
                // quantity
                const CounterQty(qty: qty),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
