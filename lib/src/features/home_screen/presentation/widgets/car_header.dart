import 'package:flutter/material.dart';

class CarHeader extends StatelessWidget {
  const CarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MERCEDES',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 64,
                  fontWeight: FontWeight.w900,
                  fontFamily: 'Formula1', // fallback to bold if not loaded
                  letterSpacing: -2,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
        // Overlapping Car Image
        Transform.translate(
          offset: const Offset(0, -20),
          child: Image.network(
            'http://localhost:3845/assets/904ac73f6752fc4834417dc79f1bf4d06bbb74cc.png',
            fit: BoxFit.contain,
            width: double.infinity,
          ),
        ),
      ],
    );
  }
}
