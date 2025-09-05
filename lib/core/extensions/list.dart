import 'package:flutter/material.dart';

extension FirstWhereExtension<T> on List<T> {
  T? firstWhereOrNull(bool Function(T element) test) {
    for (final element in this) {
      if (test(element)) return element;
    }

    return null;
  }
}

extension ListWidgetExtension on List<Widget> {
  List<Widget> gapX(double width) => [
        if (isNotEmpty) this[0],
        for (int i = 1; i < length; i++) ...[
          SizedBox(width: width),
          this[i],
        ],
      ];

  List<Widget> gapY(double height) => [
        if (isNotEmpty) this[0],
        for (int i = 1; i < length; i++) ...[
          SizedBox(height: height),
          this[i],
        ],
      ];

  List<Widget> gapWidget(Widget widget) => [
        if (isNotEmpty) this[0],
        for (int i = 1; i < length; i++) ...[
          widget,
          this[i],
        ],
      ];

  List<Widget> gapBottom(Widget widget) => [
        if (isNotEmpty) this[0],
        widget,
        for (int i = 1; i < length; i++) ...[
          this[i],
          widget,
        ],
      ];
}
