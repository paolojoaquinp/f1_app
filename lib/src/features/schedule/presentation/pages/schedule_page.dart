import 'dart:ui';
import 'package:flutter/material.dart';

class RaceSchedulePage extends StatelessWidget {
  const RaceSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final races = [
      {
        'round': '1',
        'date': '29 FEB - 02 MAR',
        'country': 'Bahrain',
        'gpName': 'Gulf Air Bahrain Grand Prix',
        'track': 'Sakhir',
        'status': 'Finished',
        'isUpcoming': false,
      },
      {
        'round': '2',
        'date': '07 - 09 MAR',
        'country': 'Saudi Arabia',
        'gpName': 'STC Saudi Arabian Grand Prix',
        'track': 'Jeddah',
        'status': 'Finished',
        'isUpcoming': false,
      },
      {
        'round': '3',
        'date': '22 - 24 MAR',
        'country': 'Australia',
        'gpName': 'Rolex Australian Grand Prix',
        'track': 'Melbourne',
        'status': 'Finished',
        'isUpcoming': false,
      },
      {
        'round': '4',
        'date': '05 - 07 APR',
        'country': 'Japan',
        'gpName': 'MSC Cruises Japanese Grand Prix',
        'track': 'Suzuka',
        'status': 'Upcoming',
        'isUpcoming': true,
      },
      {
        'round': '5',
        'date': '19 - 21 APR',
        'country': 'China',
        'gpName': 'Lenovo Chinese Grand Prix',
        'track': 'Shanghai',
        'status': 'Upcoming',
        'isUpcoming': true,
      },
      {
        'round': '6',
        'date': '03 - 05 MAY',
        'country': 'USA',
        'gpName': 'Crypto.com Miami Grand Prix',
        'track': 'Miami',
        'status': 'Upcoming',
        'isUpcoming': true,
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 120), // Space for CustomAppBar
          const Text(
            'Schedule',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              fontFamily: 'Formula1',
            ),
          ),
          const SizedBox(height: 24),
          _buildFeaturedRace(races[3]), // Next race
          const SizedBox(height: 32),
          const Text(
            'All Races',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'Formula1',
            ),
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: races.length,
            itemBuilder: (context, index) {
              return _buildRaceCard(races[index]);
            },
          ),
          const SizedBox(height: 120), // BottomNav spacing
        ],
      ),
    );
  }

  Widget _buildFeaturedRace(Map<String, dynamic> race) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF28D0C3).withValues(alpha: 0.2),
            const Color(0xFF28D0C3).withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(34),
        border: Border.all(
          color: const Color(0xFF28D0C3).withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF28D0C3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'NEXT RACE',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                'ROUND ${race['round']}',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            race['gpName'],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on, color: Color(0xFF28D0C3), size: 16),
              const SizedBox(width: 4),
              Text(
                '${race['track']}, ${race['country']}',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Icon(Icons.calendar_today, color: Colors.white, size: 16),
              const SizedBox(width: 8),
              Text(
                race['date'],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRaceCard(Map<String, dynamic> race) {
    final bool isUpcoming = race['isUpcoming'] as bool;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isUpcoming
                    ? const Color(0xFF28D0C3).withValues(alpha: 0.2)
                    : Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ROUND ${race['round']}',
                      style: TextStyle(
                        color: isUpcoming
                            ? const Color(0xFF28D0C3)
                            : Colors.white.withValues(alpha: 0.4),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      race['country'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      race['track'],
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      race['date'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isUpcoming
                            ? Colors.transparent
                            : Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                        border: isUpcoming
                            ? Border.all(
                                color: const Color(0xFF28D0C3),
                                width: 1,
                              )
                            : null,
                      ),
                      child: Text(
                        race['status'].toUpperCase(),
                        style: TextStyle(
                          color: isUpcoming
                              ? const Color(0xFF28D0C3)
                              : Colors.white.withValues(alpha: 0.6),
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white.withValues(alpha: 0.3),
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
