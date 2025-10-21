import 'package:firebase_3_5/common/styles/colors.dart';
import 'package:firebase_3_5/common/styles/text_style.dart';
import 'package:firebase_3_5/common/widgets/counter_qty.dart';
import 'package:firebase_3_5/features/app/app_view_model.dart';
import 'package:firebase_3_5/utils/keys/typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class CardPage extends StatelessWidget {
  CardPage({super.key});

  final visible = true.obs;

  @override
  Widget build(BuildContext context) {
    const String src =
        'assets/png/front-coffee.png'; // replace with your image source
    const String name = 'Coffee name';
    const double price = 3.15;
    const int qty = 2;
    return Obx(
      () => Visibility(
        visible: visible.value,
        child: Scaffold(
          appBar: AppBar(
            leading: Padding(
              padding: const EdgeInsets.all(14),
              child: GestureDetector(
                onTap: () => viewModel.page.value = 0,
                child: Container(
                  width: 32,
                  height: 32,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 1.5,
                      style: BorderStyle.solid,
                      strokeAlign: BorderSide.strokeAlignCenter,
                    ),
                  ),
                  child: SvgPicture.asset("assets/svg/arrow-left.svg"),
                ),
              ),
            ),
            title: Text(
              'Card',
              style: textStyle(
                fontFamily: Typographys.bold,
                fontSize: 24,
              ),
            ),
            actions: [
              Text(
                '1',
                style: textStyle(
                  fontFamily: Typographys.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                'Items',
                style: textStyle(
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 15),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: List.generate(
                10,
                (index) => Container(
                  width: double.infinity,
                  height: 150,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColor.light,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        offset: const Offset(0, 0.2),
                        spreadRadius: 1,
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // image
                      Expanded(
                        flex: 2,
                        child: Image.network(
                          src,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 18),
                      // detail
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // name
                            Text(
                              name,
                              style: textStyle(
                                  fontSize: 18, fontFamily: Typographys.bold),
                            ),
                            const Spacer(),
                            Text(
                              '\$${price.toStringAsFixed(2)}',
                              style: textStyle(
                                fontSize: 16,
                                fontFamily: Typographys.bold,
                              ),
                            ),
                            const Spacer(),
                            const CounterQty(qty: qty),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: Container(
            width: double.infinity,
            height: 100,
            color: Colors.amber,
          ),
        ),
      ),
    );
  }
}
