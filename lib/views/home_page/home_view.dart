import 'package:flutter/material.dart';
import 'package:sabeel/utils/size_utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children:[
          const Center(child: Text("Hello World!")),
          SizedBox(height: 12.v,)
        ],
      )
    );
  }
}
