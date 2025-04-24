import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CollectedPointsCard extends StatelessWidget {
  final int points;

  const CollectedPointsCard({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -10,
            left: -10,
            child: Image.asset(
              'assets/svg_icons/yellow_flower.png',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),

          Row(
            children: [
              SvgPicture.asset(
                'assets/svg_icons/gold-coin-singapore-dollar-icon 1.svg',
                width: 48,
                height: 48,
              ),
              const SizedBox(width: 8),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      points.toString(),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'النقاط المجمعة',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
