import 'package:flutter/material.dart';
import 'standing_card.dart';

class StandingsCard extends StatelessWidget {
  const StandingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final standings = [
      {
        'rank': '1',
        'rankSuffix': 'st',
        'teamName': 'Red Bull Racing',
        'points': '432',
        'podiums': '12',
        'wins': '9',
        'color': const Color(0xFF0600EF),
      },
      {
        'rank': '2',
        'rankSuffix': 'nd',
        'teamName': 'Mercedes-AMG',
        'points': '325',
        'podiums': '8',
        'wins': '2',
        'color': const Color(0xFF28D0C3),
      },
      {
        'rank': '3',
        'rankSuffix': 'rd',
        'teamName': 'Ferrari',
        'points': '310',
        'podiums': '9',
        'wins': '1',
        'color': const Color(0xFFFF2800),
      },
      {
        'rank': '4',
        'rankSuffix': 'th',
        'teamName': 'McLaren',
        'points': '280',
        'podiums': '7',
        'wins': '0',
        'color': const Color(0xFFFF8700),
      },
      {
        'rank': '5',
        'rankSuffix': 'th',
        'teamName': 'Aston Martin',
        'points': '210',
        'podiums': '5',
        'wins': '0',
        'color': const Color(0xFF229971),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Text(
            'Standings',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              fontFamily: 'Formula1',
            ),
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: standings.length,
          itemBuilder: (context, index) {
            final team = standings[index];
            return StandingCard(
              rank: team['rank'] as String,
              rankSuffix: team['rankSuffix'] as String,
              teamName: team['teamName'] as String,
              points: team['points'] as String,
              podiums: team['podiums'] as String,
              wins: team['wins'] as String,
              accentColor: team['color'] as Color,
            );
          },
        ),
      ],
    );
  }
}
