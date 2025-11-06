import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../feed/feed_page.dart';
import '../search/search_page.dart';
import '../reels/reels_page.dart';
import '../shop/shop_page.dart';
import '../profile/profile_page.dart';

class MainController extends GetxController {
  final RxInt tabIndex = 0.obs;

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }

  final List<Widget> pages = [
    FeedPage(), // Index 0
    SearchPage(), // Index 1
    ReelsPage(), // Index 2
    ShopPage(), // Index 3
    ProfilePage(), // Index 4
  ];
}
