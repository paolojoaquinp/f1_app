import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:liquido/liquido.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool liquidMode;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.liquidMode = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 12.0),
      // color: Colors.red,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildBackground(
            child: Container(
              height: 62,
              width: 300,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      // Animated Indicator
                      AnimatedAlign(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOutCubic,
                        alignment: _getAlignment(currentIndex),
                        child: Container(
                          width: constraints.maxWidth / 3,
                          height: 54,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(70),
                          ),
                        ),
                      ),
                      // Buttons
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildNavButton(
                            constraints,
                            Icons.home_rounded,
                            'Home',
                            0,
                          ),
                          _buildNavButton(
                            constraints,
                            Icons.calendar_month_rounded,
                            'Schedule',
                            1,
                          ),
                          _buildNavButton(
                            constraints,
                            Icons.groups_rounded,
                            'Teams',
                            2,
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground({required Widget child}) {
    if (liquidMode) {
      return Glass(
        blurSigma: 20,
        refractionBorder: 6.5,
        brightnessCompensation: 0.1,
        shape: const StadiumBorder(),
        child: child,
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(70),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(70),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 0,
            ),
          ),
          child: child,
        ),
      ),
    );
  }

  Alignment _getAlignment(int index) {
    switch (index) {
      case 0:
        return const Alignment(-1.0, 0.0);
      case 1:
        return const Alignment(0.0, 0.0);
      case 2:
        return const Alignment(1.0, 0.0);
      default:
        return const Alignment(-1.0, 0.0);
    }
  }

  Widget _buildNavButton(
    BoxConstraints constraints,
    IconData icon,
    String label,
    int index,
  ) {
    final bool isActive = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: constraints.maxWidth / 3,
        height: 62,
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive
                  ? const Color(0xFF28D0C3)
                  : Colors.white.withValues(alpha: 0.6),
              size: 24,
            ),
            Text(
              label,
              style: TextStyle(
                color: isActive
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.6),
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
