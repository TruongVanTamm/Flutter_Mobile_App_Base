import 'package:easychinese_app/core/constants/colors.dart';
import 'package:easychinese_app/core/constants/media.dart';
import 'package:easychinese_app/core/extensions/num.dart';
import 'package:easychinese_app/presentation/widgets/bottom_navigation/bottom_navigation_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class BottomNavigationBarCustom extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const BottomNavigationBarCustom({super.key, required this.navigationShell});

  // int _getIndex(BuildContext context) {
  //   final location = GoRouterState.of(context).uri.toString();
  //   if (location.startsWith('/learn')) return 0;
  //   if (location.startsWith('/practice')) return 1;
  //   if (location.startsWith('/profile')) return 2;
  //   return 0;
  // }

  @override
  Widget build(BuildContext context) {
    // final currentIndex = _getIndex(context);
    return Column(
      children: [
        Expanded(child: navigationShell),
        Material(
          color: Colors.white,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: grayColor2,
                  width: 1,
                  style: BorderStyle.solid,
                ),
              ),
            ),
            child: BottomNavigatorListItem(
              navigationShell: navigationShell,
              titleStyle: TextStyle(fontSize: 12.s),
              items: [
                _navigationItem(iconHome, "Learn"),
                _navigationItem(iconPronounce, "Practice"),
                _navigationItem(iconSetting, "Profile"),
              ],
              indexSelected: navigationShell.currentIndex,
            ),
          ),
        ),
      ],
    );
  }

  BottomNavigatorItem _navigationItem(String icon, String title) {
    return BottomNavigatorItem(
      icon: _buildIcon(icon, grayColor1),
      title: title,
      activeIcon: _buildIcon(icon, blueColor2),
    );
  }

  Widget _buildIcon(String icon, Color color) {
    return SvgPicture.asset(
      icon,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      width: 24.s,
      height: 24.s,
    );
  }
}
