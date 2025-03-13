import 'package:flutter/material.dart';

class CircleQuizScreen extends StatefulWidget {
  const CircleQuizScreen({Key? key}) : super(key: key);

  @override
  State<CircleQuizScreen> createState() => _CircleQuizScreenState();
}

class _CircleQuizScreenState extends State<CircleQuizScreen> {
  final List<CircleOption> _options = [
    CircleOption(label: 'dawn'),
    CircleOption(label: 'pre work'),
    CircleOption(label: 'post work'),
    CircleOption(label: 'midnight'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final circleSize = 100.0;
    final spacing = (width - (2 * circleSize)) / 3;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            spacing: spacing,
            runSpacing: 24,
            children: _options.map((option) => _buildCircleOption(option, circleSize)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleOption(CircleOption option, double size) {
    return GestureDetector(
      onTap: () {
        setState(() {
          for (var o in _options) {
            o.isSelected = false;
          }
          option.isSelected = true;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: option.isSelected ? Colors.indigo : Colors.grey.shade200,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            option.label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: option.isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

class CircleOption {
  final String label;
  bool isSelected;

  CircleOption({required this.label, this.isSelected = false});
}
