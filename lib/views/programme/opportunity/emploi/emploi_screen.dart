import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/consts/colors.dart';

/*class JobScreen extends StatelessWidget {
  const JobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(
                  'Emplois disponibles',
                  style: GoogleFonts.roboto(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child:  Text(
                    'Voir tout',
                    style: GoogleFonts.roboto(
                      color: Colors.blue,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            Column(
              children: [
                _buildJobCard(
                  title: 'Développeur Flutter',
                  location: 'Tunis, Tunisie',
                  salary: '3000 TND',
                ),
                _buildJobCard(
                  title: 'Designer UI/UX',
                  location: 'Sfax, Tunisie',
                  salary: '2500 TND',
                ),
                _buildJobCard(
                  title: 'Chef de projet IT',
                  location: 'Sousse, Tunisie',
                  salary: '4000 TND',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJobCard({
    required String title,
    required String location,
    required String salary,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff667085).withOpacity(0.3),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:  GoogleFonts.roboto(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                location,
                style: GoogleFonts.roboto(
                  color: Color(0xff667085),
                  fontSize: 14.0,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                'Salaire: $salary',
                style: GoogleFonts.roboto(
                  color: Colors.green,
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12.0),
              Center(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.purple),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                  onPressed: () {},
                  child:  Text(
                    'Postuler',
                    style: GoogleFonts.roboto(color: Colors.purple),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/
