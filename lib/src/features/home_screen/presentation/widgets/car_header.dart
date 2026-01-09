import 'package:flutter/material.dart';

class CarHeader extends StatelessWidget {
  const CarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background Glow/Highlight
          Positioned(
            top: 40,
            left: -10,
            child: Container(
              width: MediaQuery.sizeOf(context).width * 0.9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    // color: Colors.red.withOpacity(0.9),
                    color: const Color(0xFF28D0C3).withOpacity(0.7),
                    blurRadius: 100,
                    spreadRadius: 20,
                  ),
                ],
              ),
              height: 200,
            ),
          ),
          // Background Text
          Positioned(
            top: 45,
            left: 24,
            child: Text(
              'MERCEDES',
              style: TextStyle(
                color: Colors.white,
                fontSize: 64,
                fontWeight: FontWeight.w900,
                fontFamily: 'Formula1',
                height: 1.0,
                letterSpacing: -2,
              ),
            ),
          ),
          // Overlapping Car Image
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Transform.translate(
              offset: const Offset(-50, 0),
              child: Transform.scale(
                scale: 1.5,
                child: Image.network(
                  'http://localhost:3845/assets/904ac73f6752fc4834417dc79f1bf4d06bbb74cc.png',
                  fit: BoxFit.contain,
                  width: double.infinity,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
