import 'package:flutter/material.dart';
import 'package:islam786/Config/Colors/app_colors.dart';
import 'package:islam786/Utils/mediaquery_extension.dart';
import 'package:islam786/app_shell/app_shell_io.dart';

import '../Controller/home_controller.dart';

class HomeDrawer extends StatelessWidget {
  final HomeController controller;

  const HomeDrawer({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Center(
                child: Column(
                  children: [
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: Image.asset('assets/Islamic_app_Icon.png'),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // SizedBox(height: context.heightPct(0.02)),

            // Padding(
            //   padding: EdgeInsets.symmetric(
            //     horizontal: context.widthPct(0.055),
            //   ),
            //   child: Text(
            //     'MENU',
            //     style: TextStyle(
            //       color: Colors.grey.shade500,
            //       fontSize: context.scaledFont(10),
            //       fontWeight: FontWeight.w800,
            //       letterSpacing: 1.2,
            //     ),
            //   ),
            // ),
            SizedBox(height: context.heightPct(0.008)),

            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: context.widthPct(0.025),
                  vertical: 2,
                ),
                children: [
                  buildGroupedMenu(
                    context,
                    showGroupTitle: true,
                    hiddenGroupTitles: const {
                      MenuGroup.appShell,
                      MenuGroup.support,
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.widthPct(0.025),
                vertical: context.heightPct(0.008),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () {
                  Navigator.pop(context);
                  controller.continueReading();
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(
                    context.widthPct(0.045).clamp(14.0, 20.0).toDouble(),
                  ),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryDark.withValues(alpha: 0.16),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: AppColors.white.withValues(alpha: 0.22),
                          ),
                        ),
                        child: Image.asset('assets/Quran_image.png'),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Read Quran Pak',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: context.scaledFont(17),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Choose from all 30 Paras',
                              style: TextStyle(
                                color: AppColors.white.withValues(alpha: 0.82),
                                fontSize: context.scaledFont(12),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.auto_awesome_rounded,
                        color: Color(0xFFFFD36A),
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
