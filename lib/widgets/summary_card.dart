import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    const double allowedLeaves = 12;
    const double takenLeaves = 4.5;

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Column(
              children: [
                Text("12"),
                Text("Allowed"),
              ],
            ),
            const Column(
              children: [
                Text("4.5"),
                Text("Taken"),
              ],
            ),
            Column(
              children: [
                Text("${allowedLeaves - takenLeaves}"),
                const Text("Remaining"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}