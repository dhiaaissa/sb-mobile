import 'package:flutter/material.dart';
import 'package:sabeel/views/programme/opportunity/emploi/emploi_screen.dart';
import 'package:sabeel/views/programme/opportunity/formation/formation_screen.dart';


class OpportunityWidget extends StatelessWidget {
  const OpportunityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: const [
        TrainingsScreen(label:"الدورة تكوينية" ,),
        SizedBox(height: 16.0),
      //  JobScreen(),
      ],
    );
  }
}
