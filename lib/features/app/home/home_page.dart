import 'package:firebase_3_5/common/widgets/home_header.dart';
import 'package:firebase_3_5/common/widgets/search_bar.dart';
import 'package:firebase_3_5/common/widgets/vertical_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    int count = 0;
    TextEditingController controller = TextEditingController();
    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          color: Colors.grey[50],
          width: double.infinity,
          padding: const EdgeInsets.only(top: 32, left: 24, right: 24),
          child: Column(
            children: [
              HomeHeader(count: count),
              const SizedBox(height: 24),
              HomeSearchBar(controller: controller),
              const SizedBox(height: 32),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 20,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 9 / 16,
                ),
                itemBuilder: (context, index) => const VerticalCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
