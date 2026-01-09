import 'package:f1_app/src/features/home_screen/presentation/widgets/custom_app_bar.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/custom_bottom_nav.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/driver_card.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/car_header.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/standings_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
          const SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 60), // Space for CustomAppBar
                  CarHeader(),
                  SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0),
                    child: Text(
                      'Drivers',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Formula1',
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      children: [
                        DriverCard(
                          number: '63',
                          firstName: 'George',
                          lastName: 'Russel',
                        ),
                        SizedBox(width: 16),
                        DriverCard(
                          number: '12',
                          firstName: 'Kimi',
                          lastName: 'Antonelli',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),
                  StandingsCard(),
                  SizedBox(height: 120), // BottomNav spacing
                ],
              ),
            ),
          ),
          // Buttons on top
          const CustomAppBar(),
          // Bottom Nav on top
          const CustomBottomNav(),
        ],
      ),
    );
  }
}
