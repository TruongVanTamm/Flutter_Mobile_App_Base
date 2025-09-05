import 'package:easychinese_app/core/constants/colors.dart';
import 'package:easychinese_app/core/extensions/num.dart';
import 'package:easychinese_app/core/utils/common.dart';
import 'package:easychinese_app/core/utils/platform_utils.dart';
import 'package:easychinese_app/presentation/widgets/common/ink_wrap.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BottomNavigatorListItem extends StatelessWidget {
  final List<BottomNavigatorItem> items;
  final int indexSelected;
  final Color unselectColor;
  final Color colorSelected;
  final TextStyle titleStyle;
  final StatefulNavigationShell navigationShell;

  const BottomNavigatorListItem({
    super.key,
    required this.items,
    this.indexSelected = 0,
    this.unselectColor = grayColor1,
    this.colorSelected = blueColor2,
    this.titleStyle = const TextStyle(fontSize: 12),
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(children: List.generate(items.length, _buildNavigationItem)),
        SizedBox(height: getAppPaddingBottom(context)),
      ],
    );
  }

  Widget _buildNavigationItem(int index) {
    final item = items[index];
    final isSelected = index == indexSelected;

    return Expanded(
      child: InkWrap(
        onTap: () {
          navigationShell.goBranch(index);
        },
        disableSplash: isIos(),
        disableHighlight: isIos(),
        child: _buildItem(
          item: item,
          color: unselectColor,
          isSelected: isSelected,
          index: index,
        ),
      ),
    );
  }

  Widget _buildItem({
    required BottomNavigatorItem item,
    required bool isSelected,
    required Color color,
    required int index,
  }) {
    final itemColor = isSelected ? colorSelected : color;
    final icon = isSelected ? item.activeIcon : item.icon;

    return Container(
      padding: EdgeInsets.only(top: 10.s, bottom: 8.s),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          icon,
          SizedBox(height: 2.s),
          Text(
            item.title,
            style: titleStyle.copyWith(
              color: itemColor,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class BottomNavigatorItem {
  final String? key;
  final Widget icon;
  final Widget activeIcon;
  final String title;

  const BottomNavigatorItem({
    this.key,
    required this.icon,
    required this.activeIcon,
    required this.title,
  });
}
