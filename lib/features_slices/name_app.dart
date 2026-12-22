import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:islam786/features_slices/View/Duas/duas_screen.dart';
import 'package:islam786/features_slices/View/Home/home_screen.dart';
import 'package:islam786/features_slices/View/Quran/quran_screen.dart';
import 'package:islam786/features_slices/View/Namaz/namaz_screen.dart';
import 'package:islam786/features_slices/View/Tasbeeh/tasbeeh_screen.dart';
import 'package:zi_core/zi_core_io.dart';

import '../app_shell/app_shell_io.dart';
import 'app_shell_controller.dart';

class NameAppView extends GetView<AppShellController> {
  const NameAppView({super.key});

  static final List<TabItem> _mainPages = [
    TabItem(icon: Icons.home, title: 'Home'),
    // TabItem(icon: Icons.mosque_rounded, title: 'Dua'),
    TabItem(icon: Icons.menu_book_rounded, title: 'Quran'),
    TabItem(icon: Icons.access_time_filled_rounded, title: 'Namaz'),
    TabItem(icon: Icons.fingerprint_rounded, title: 'Tasbeeh'),
    // TabItem(icon: Icons.menu, title: 'Menu'),
  ];

  static final List<Widget> _pages = [
    const HomeScreen(),
    // const DuaScreen(),
    const SizedBox.shrink(),
    NamazScreen(),
    const TasbeehScreen(),
    // MenuView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selectedIndex = controller.selectedIndex.value;
      final pages = List<Widget>.of(_pages);
      pages[1] = QuranScreen(isActive: selectedIndex == 1);
      return ZiScaffoldB(
        showPagePadding: false,
        body: IndexedStack(index: selectedIndex, children: pages),
        bottomNavigationBar: ZiBottomBar(
          items: _mainPages,
          currentIndex: selectedIndex,
          onTap: controller.selectTab,
          type: ZiBottomBarType.fancy,
          style: ZiBottomBarStyle(
            backgroundColor: ZiColors.white,
            color: ZiColors.textMuted,
            colorSelected: ZiColors.primary,
          ),
        ),
      );
    });
  }
}
