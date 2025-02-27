import 'package:flutter/material.dart';
import 'package:sabeel/views/programme/opportunity/opportunity_screen.dart';
class ProgrammeScreen extends StatelessWidget {
  const ProgrammeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: TabBar(
                indicatorColor: Color(0xFF6C33DB),
                indicatorWeight: 3.0,
                labelColor: Color(0xFF6C33DB),
                unselectedLabelColor: Color(0xff667085),
                labelStyle: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.normal,
                ),
                tabs: [
                  Tab(text: 'Opportunity'),
                  Tab(text: 'Resource'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  const OpportunityWidget(),
                  const Center(child: Text("Resource à venir")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
