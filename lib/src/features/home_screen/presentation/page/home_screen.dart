import 'package:f1_app/src/features/home_screen/presentation/widgets/custom_app_bar.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/custom_bottom_nav.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/driver_card.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/car_header.dart';
import 'package:f1_app/src/features/home_screen/presentation/widgets/standings_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF0A0A0A),
      body: Stack(
        children: [
          // Background Glows
          _buildBackgroundGlows(),

          // Grid Pattern
          _buildGridPattern(),

          // Main Pages
          IndexedStack(
            index: _currentIndex,
            children: [
              _buildHomePage(),
              _buildPlaceholderPage('Schedule Page'),
              _buildPlaceholderPage('Teams Page'),
            ],
          ),

          // Buttons on top (Fixed)
          const CustomAppBar(),

          // Bottom Nav
          CustomBottomNav(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundGlows() {
    return Stack(
      children: [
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
      ],
    );
  }

  Widget _buildGridPattern() {
    return Positioned.fill(
      child: Opacity(
        opacity: 0.2,
        child: SvgPicture.network(
          'http://localhost:3845/assets/6b8950af4fdb528de4a0681f69faaeb7169895df.svg',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildHomePage() {
    return const SafeArea(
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
    );
  }

  Widget _buildPlaceholderPage(String title) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 24),
      ),
    );
  }
}
