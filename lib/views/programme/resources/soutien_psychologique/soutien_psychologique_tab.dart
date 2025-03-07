import 'package:flutter/material.dart';
import 'package:sabeel/shared_widget/psychologieCard.dart';
import 'package:sabeel/utils/size_utils.dart';

class SoutienPsychologiqueTab extends StatefulWidget {
  const SoutienPsychologiqueTab({super.key});

  @override
  State<SoutienPsychologiqueTab> createState() => _SoutienPsychologiqueTabState();
}

class _SoutienPsychologiqueTabState extends State<SoutienPsychologiqueTab> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Two items per row
          mainAxisSpacing: 20.v, // Vertical spacing between rows
          mainAxisExtent: 159.v,
          crossAxisSpacing: 12, // Horizontal spacing between items
          childAspectRatio: 0.48,
        ),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Psychologiecard(
            title: "نجار",
            points: "500",
            description: "3 سنين خبرة",
            address: 'نابل',
          );
        });  }
}