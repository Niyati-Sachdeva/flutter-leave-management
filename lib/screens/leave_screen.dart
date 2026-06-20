import 'package:flutter/material.dart';

import '../models/leave_application.dart';
import '../widgets/leave_form_dialog.dart';
import '../widgets/summary_card.dart';

class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});

  @override
  State<LeaveScreen> createState() =>
      _LeaveScreenState();
}

class _LeaveScreenState
    extends State<LeaveScreen> {

  final List<LeaveApplication> leaveList = [
    LeaveApplication(
      fromDate: DateTime(2026, 6, 10),
      toDate: DateTime(2026, 6, 10),
      isHalfDay: false,
      reason: "Medical Leave",
      status: "Approved",
    ),
    LeaveApplication(
      fromDate: DateTime(2026, 6, 15),
      toDate: DateTime(2026, 6, 16),
      isHalfDay: true,
      reason: "Personal Work",
      status: "Pending",
    ),
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case "Approved":
        return Colors.green;
      case "Pending":
        return Colors.orange;
      case "Rejected":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void openForm() {
    showDialog(
      context: context,
      builder: (_) => LeaveFormDialog(
        onSubmit: (leave) {
          setState(() {
            leaveList.insert(0, leave);
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Staff Leave Management",
        ),
      ),

      floatingActionButton:
          FloatingActionButton(
        onPressed: openForm,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          const SummaryCard(),

          Expanded(
            child: ListView.builder(
              itemCount: leaveList.length,
              itemBuilder: (context, index) {
                final leave = leaveList[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(leave.reason),

                    subtitle: Text(
                      "${leave.fromDate.day}/${leave.fromDate.month}/${leave.fromDate.year}"
                      " - "
                      "${leave.toDate.day}/${leave.toDate.month}/${leave.toDate.year}",
                    ),

                    trailing: Chip(
                      label:
                          Text(leave.status),
                      backgroundColor:
                          getStatusColor(
                        leave.status,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}