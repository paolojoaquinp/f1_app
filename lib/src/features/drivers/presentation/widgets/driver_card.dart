import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DriverCard extends StatelessWidget {
  const DriverCard({super.key});

  @override
  Widget build(BuildContext context) {
    // The main card background frame from Figma is 336x148.
    // We will use a Container with that height, and allow width to be flexible or fixed.
    return SizedBox(
      width: 336,
      height: 148,
      child: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          // Rank "1"
          Positioned(
            left: 20, // Relative to left 47-27 = 20
            top: 20, // Approximate top padding
            child: Text(
              '1',
              style: GoogleFonts.pathwayExtreme(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 25 / 20,
              ),
            ),
          ),
          // Name "Max Verstappen" and Team
          Positioned(
            left: 20,
            top: 60, // Approximate vertical position
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Max',
                  style: GoogleFonts.pathwayExtreme(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 21 / 16,
                  ),
                ),
                Text(
                  'Verstappen',
                  style: GoogleFonts.pathwayExtreme(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 25 / 20,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Red Bull Racing',
                  style: GoogleFonts.pathwayExtreme(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFFCCCDD7),
                    height: 13 / 11,
                  ),
                ),
              ],
            ),
          ),
          // Driver Image
          // The image in Figma is 132x132.
          // It is positioned relative to the card.
          // Figma React code: left-[223px] (rel 196), top-[228px] (rel 16).
          Positioned(
            left: 196,
            top: 16,
            width: 132,
            height: 132,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                "assets/images/verstappen.png",
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.5),
              ),
            ),
          ),
          // Image 17 (Car/Number background?)
          // // Figma: left-[215px] (rel 188), top-[272px] (rel 60). w:148 h:88
          // Positioned(
          //   left: 188,
          //   top: 60,
          //   width: 148,
          //   height: 88,
          //   child: Image.asset(
          //     "assets/images/sergio-perez.png",
          //     fit: BoxFit.contain,
          //   ),
          // ),
          // Points "255 PTS"
          // Figma: Center X 289 (rel 262). Top 330.5 (rel 118.5).
          // 262 is center of text.
          Positioned(
            left: 262 - (100 / 2), // Approximating width to center
            width: 100,
            top: 118.5 - (25 / 2), // Centered vertically on this point
            child: Text(
              '255 PTS',
              textAlign: TextAlign.center,
              style: GoogleFonts.pathwayExtreme(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 25 / 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
