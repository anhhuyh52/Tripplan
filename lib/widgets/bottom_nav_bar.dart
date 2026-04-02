import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  static const _icons = [
    Icons.apps_rounded,
    Icons.bookmark_rounded,
    Icons.location_on_rounded,
    Icons.settings_rounded,
  ];

  static const double _pillSize = 52.0;
  static const double _gap = 10.0;
  static const int _count = 4;
  static const double _padding = 8.0;

  static const double _totalWidth = _count * _pillSize + (_count - 1) * _gap;


  double _leftPosition(int index) {
    return _padding + index * (_pillSize + _gap);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: _totalWidth + _padding * 2,
        height: _pillSize + _padding * 2,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.25),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Stack(
          children: [
            // ✅ Sliding pill (pixel-perfect)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeInOut,
              left: _leftPosition(selectedIndex),
              top: _padding,
              child: Container(
                width: _pillSize,
                height: _pillSize,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.22),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // ✅ Icons
            Positioned.fill(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_count, (i) {
                  return Padding(
                    padding: EdgeInsets.only(right: i < _count - 1 ? _gap : 0),
                    child: GestureDetector(
                      onTap: () => onTap(i),
                      behavior: HitTestBehavior.opaque,
                      child: SizedBox(
                        width: _pillSize,
                        height: _pillSize,
                        child: Icon(
                          _icons[i],
                          size: 24,
                          color: i == selectedIndex ? Colors.white : Colors.white54,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
