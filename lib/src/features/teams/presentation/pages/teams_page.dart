import 'dart:ui';
import 'package:flutter/material.dart';

class TeamsPage extends StatelessWidget {
  const TeamsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final teams = [
      {
        'name': 'Red Bull Racing',
        'shortName': 'Red Bull',
        'color': const Color(0xFF0600EF),
        'logo': 'RB',
      },
      {
        'name': 'Mercedes-AMG',
        'shortName': 'Mercedes',
        'color': const Color(0xFF28D0C3),
        'logo': 'M',
      },
      {
        'name': 'Scuderia Ferrari',
        'shortName': 'Ferrari',
        'color': const Color(0xFFFF2800),
        'logo': 'F',
      },
      {
        'name': 'McLaren Formula 1',
        'shortName': 'McLaren',
        'color': const Color(0xFFFF8700),
        'logo': 'M',
      },
      {
        'name': 'Aston Martin Aramco',
        'shortName': 'Aston Martin',
        'color': const Color(0xFF229971),
        'logo': 'AM',
      },
      {
        'name': 'Alpine F1 Team',
        'shortName': 'Alpine',
        'color': const Color(0xFF0093CC),
        'logo': 'A',
      },
      {
        'name': 'Williams Racing',
        'shortName': 'Williams',
        'color': const Color(0xFF64C4FF),
        'logo': 'W',
      },
      {
        'name': 'VCARB (Racing Bulls)',
        'shortName': 'RB',
        'color': const Color(0xFF6692FF),
        'logo': 'RB',
      },
      {
        'name': 'Stake F1 Team Sauber',
        'shortName': 'Sauber',
        'color': const Color(0xFF52E252),
        'logo': 'S',
      },
      {
        'name': 'Haas F1 Team',
        'shortName': 'Haas',
        'color': const Color(0xFFB6BABD),
        'logo': 'H',
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 120), // Space for CustomAppBar
          const Text(
            'Teams',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              fontFamily: 'Formula1',
            ),
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemCount: teams.length,
            itemBuilder: (context, index) {
              final team = teams[index];
              return _buildTeamCard(team);
            },
          ),
          const SizedBox(height: 120), // BottomNav spacing
        ],
      ),
    );
  }

  Widget _buildTeamCard(Map<String, dynamic> team) {
    final Color teamColor = team['color'] as Color;
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: teamColor.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              // Team Color Accent Side
              Positioned(
                top: 0,
                bottom: 0,
                left: 0,
                width: 4,
                child: Container(
                  decoration: BoxDecoration(
                    color: teamColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          team['shortName'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          team['name'] as String,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 10,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: teamColor.withValues(alpha: 0.1),
                          ),
                          child: Text(
                            team['logo'] as String,
                            style: TextStyle(
                              color: teamColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white.withValues(alpha: 0.3),
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
