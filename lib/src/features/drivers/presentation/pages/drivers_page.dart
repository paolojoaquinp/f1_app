import 'package:f1_app/src/features/drivers/presentation/widgets/custom_app_bar.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/driver_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DriversPage extends StatelessWidget {
  const DriversPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF0A0A0A),
      body: Stack(
        children: [
          // Background Glows (Lights)
          Positioned(
            top: -109,
            right: -150,
            child: Container(
              width: 334,
              height: 334,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF28D0C3).withOpacity(0.4),
                    blurRadius: 150,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF28D0C3).withOpacity(0.4),
                    blurRadius: 150,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          // Grid Pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.2,
              child: SvgPicture.network(
                'http://localhost:3845/assets/6b8950af4fdb528de4a0681f69faaeb7169895df.svg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Main Content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Transform.translate(
                offset: const Offset(0, -10),
                child: const DriverCard(
                  number: '63',
                  firstName: 'George',
                  lastName: 'Russel',
                ),
              ),
            ),
          ),
          // Custom App Bar on top
          const CustomAppBar(),
        ],
      ),
    );
  }
}
