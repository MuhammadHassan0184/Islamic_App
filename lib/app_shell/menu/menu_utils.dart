// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islam786/app_shell/sand_box/test_shell_global.dart';
import 'package:share_plus/share_plus.dart';
import 'package:zi_core/zi_core_io.dart';

import '../app_shell_io.dart';

enum MenuGroup {
  userAccount,
  settings,
  support,
  other,
  appShell,
  store,
  development,
}

// Menu Model
class MenuModel {
  final IconData prefix;
  final String label;
  final MenuGroup group;
  // final MenuState state;
  final ZiTapAction action;
  final Future<void> Function(BuildContext context)? customAction;

  const MenuModel({
    required this.prefix,
    required this.label,
    required this.group,
    // this.state = MenuState.enabled,
    required this.action,
    this.customAction,
  });
}

// Menu List
final List<MenuModel> menuList = [
  // --------------User Account--------------//
  // MenuModel(
  //   prefix: Icons.store_mall_directory_rounded,
  //   label: 'Store Settings',
  //   group: MenuGroup.userAccount,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: StoreMenuView()),
  // ),
  // // Edit Profile
  // MenuModel(
  //   prefix: Icons.person_outline_rounded,
  //   label: 'Edit Profile',
  //   group: MenuGroup.userAccount,
  //   action: ZiTapAction(
  //     type: ZiTapActionType.openPage,
  //     page: EditProfileView(),
  //   ),
  // ),
  // // Reset Password
  // MenuModel(
  //   prefix: Icons.password_outlined,
  //   label: 'Reset Password',
  //   group: MenuGroup.userAccount,
  //   action: ZiTapAction(
  //     type: ZiTapActionType.openPage,
  //     page: ResetPasswordView(),
  //   ),
  // ),

  // // Report a Bug
  // MenuModel(
  //   prefix: Icons.bug_report_outlined,
  //   label: 'Report a Bug',
  //   group: MenuGroup.settings,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: ReportBugView()),
  // ),
  // // help
  // MenuModel(
  //   prefix: Icons.help_outline_rounded,
  //   label: 'FAQs Help',
  //   group: MenuGroup.settings,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: FAQsView()),
  // ),
  // // theme
  // MenuModel(
  //   prefix: Icons.dark_mode_outlined,
  //   label: 'Dark Mode',
  //   group: MenuGroup.settings,
  //   action: ZiTapAction(type: ZiTapActionType.custom),
  // ),
  // // Help & Support
  // MenuModel(
  //   prefix: Icons.support_agent_rounded,
  //   label: 'Help & Support',
  //   group: MenuGroup.support,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: TestShellView()),
  // ),

  // Privacy Policy
  MenuModel(
    prefix: Icons.privacy_tip_outlined,
    label: 'Privacy Policy',
    group: MenuGroup.appShell,
    action: ZiTapAction(
      type: ZiTapActionType.openPage,
      page: PrivacyPolicyPage(),
    ),
  ),
  // T&C
  MenuModel(
    prefix: Icons.list_alt_rounded,
    label: 'Terms & Conditions',
    group: MenuGroup.appShell,
    action: ZiTapAction(
      type: ZiTapActionType.openPage,
      page: TermsConditionsPageView(),
    ),
  ),
  MenuModel(
    prefix: Icons.contact_support_outlined,
    label: 'Contact Us',
    group: MenuGroup.support,
    action: ZiTapAction(type: ZiTapActionType.openPage, page: ContactUsView()),
  ),

  // --------------App Shell--------------//
  // About App
  MenuModel(
    prefix: Icons.info_outlined,
    label: 'About App',
    group: MenuGroup.appShell,
    action: ZiTapAction(type: ZiTapActionType.openPage, page: AboutPageView()),
  ),
  // Rate App
  MenuModel(
    prefix: Icons.star_rate_outlined,
    label: 'Rate App',
    group: MenuGroup.appShell,
    action: ZiTapAction(
      type: ZiTapActionType.openUrl,
      url: "https://play.google.com/store/apps/details?id=com.dev99.islam101",
    ),
  ),
  MenuModel(
    prefix: Icons.share_outlined,
    label: 'Share App',
    group: MenuGroup.appShell,
    action: ZiTapAction(type: ZiTapActionType.custom),
    customAction: _shareApp,
  ),
  // Disclaimer
  // MenuModel(
  //   prefix: Icons.cast_outlined,
  //   label: 'Disclaimer',
  //   group: MenuGroup.appShell,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: DisclaimerPage()),
  // ),
  // Return & Refund Policy
  // MenuModel(
  //   prefix: Icons.reset_tv_rounded,
  //   label: 'Return & Refund Policy',
  //   group: MenuGroup.appShell,
  //   action: ZiTapAction(
  //     type: ZiTapActionType.openPage,
  //     page: ReturnRefundPolicyPage(),
  //   ),
  // ),

  // More Apps
  MenuModel(
    prefix: Icons.category_outlined,
    label: 'More Apps',
    group: MenuGroup.appShell,
    action: ZiTapAction(
      type: ZiTapActionType.openUrl,
      url: 'https://play.google.com/store/apps/developer?id=MHassan',
    ),
  ),

  // Logout

  // if
  // Test Page
  if (AppConfig.environment == ZiEnvironment.development) ...{
    //Test Shell
    MenuModel(
      prefix: Icons.developer_mode,
      label: 'Test Shell',
      group: MenuGroup.development,
      action: ZiTapAction(
        type: ZiTapActionType.openPage,
        page: TestShellView(),
      ),
    ),
    //Test Shell Widgets
    MenuModel(
      prefix: Icons.developer_board_rounded,
      label: 'Test Shell Widgets',
      group: MenuGroup.development,
      action: ZiTapAction(
        type: ZiTapActionType.openPage,
        page: TestShellWidgetsView(),
      ),
    ),
    //Test Shell Widgets
    MenuModel(
      prefix: Icons.developer_board_rounded,
      label: 'Shell Global Widgets',
      group: MenuGroup.development,
      action: ZiTapAction(
        type: ZiTapActionType.openPage,
        page: TestShellGlobalView(),
      ),
    ),
  },
];

// ----------------- Featch Menu -----------------//
Widget buildGroupedMenu(
  BuildContext context, {
  List<MenuGroup>? groups,
  bool showGroupTitle = true,
  Set<MenuGroup> hiddenGroupTitles = const {},
}) {
  final effectiveGroups = groups ?? MenuGroup.values;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: effectiveGroups.map((group) {
      final items = menuList
          // .where((e) => e.group == group && e.state != MenuState.hidden)
          .where((e) => e.group == group)
          .toList();
      if (items.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showGroupTitle && !hiddenGroupTitles.contains(group))
            Padding(
              padding: const EdgeInsets.only(top: 12, left: 12, bottom: 4),
              child: Text(
                group.name.toUpperCase(),
                style: ZiTypoStyles.caption,
              ),
            ),
          ...items.map((item) {
            return ZiMenuTile1(
              icon: item.prefix,
              iconPrefixColor: item.label == "Logout"
                  ? Colors.red
                  : Colors.grey,
              label: item.label,
              action: item.customAction == null
                  ? item.action
                  : ZiTapAction(
                      type: ZiTapActionType.custom,
                      onTap: () => unawaited(item.customAction!(context)),
                    ),
              // enabled: item.state == MenuState.enabled,
              // action:  item.state == MenuState.enabled ? item.action : null,
            );
          }),
        ],
      );
    }).toList(),
  );
}

Future<void> _shareApp(BuildContext context) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  try {
    final result = await SharePlus.instance.share(
      ShareParams(
        title: 'Islam101',
        text:
            'Explore Islam101 for prayer times and Islamic resources: '
            'https://play.google.com/store/apps/details?id=com.dev99.islam101',
      ),
    );
    if (result.status == ShareResultStatus.unavailable &&
        messenger != null &&
        messenger.mounted) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Sharing is not available on this device.'),
        ),
      );
    }
  } on PlatformException catch (error) {
    _showShareError(messenger, error);
  } on MissingPluginException catch (error) {
    _showShareError(messenger, error);
  }
}

void _showShareError(ScaffoldMessengerState? messenger, Object error) {
  debugPrint('Unable to share the app: $error');
  if (messenger == null || !messenger.mounted) return;
  messenger.showSnackBar(
    const SnackBar(content: Text('Unable to open the share menu.')),
  );
}
