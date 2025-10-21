import 'package:flutter/widgets.dart';
import 'package:firebase_3_5/features/app/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final viewModel = Get.put(AppViewModel());

class AppViewModel extends GetxController {
  // --- | ---
  final RxInt page = RxInt(0);
  final loading = true.obs;

  final pages = <Map<String, dynamic>>[
    {
      "page": const HomePage(),
      "icon": "assets/svg/home.svg",
      "title": "Home",
    },
    {
      "page": const Center(child: Text("Cart Page Placeholder")),
      "icon": "assets/svg/coffee.svg",
      "title": "Cart",
    },
    {
      "page": const Center(child: Text("Favorite")),
      "icon": "assets/svg/favorite.svg",
      "title": "Favorites",
    },
    {
      "page": const Center(child: Text("Profile")),
      "icon": "assets/svg/user.svg",
      "title": "Profile",
    },
  ];

  // --- | ---

  Future delayed() async {
    await Future.delayed(const Duration(seconds: 2));
  }
}
