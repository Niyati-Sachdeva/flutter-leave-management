import 'package:flutter/material.dart';
import '../models/leave_application.dart';

class LeaveFormDialog extends StatefulWidget {
  final Function(LeaveApplication) onSubmit;

  const LeaveFormDialog({
    super.key,
    required this.onSubmit,
  });

  @override
  State<LeaveFormDialog> createState() =>
      _LeaveFormDialogState();
}

class _LeaveFormDialogState
    extends State<LeaveFormDialog> {
  DateTime? fromDate;
  DateTime? toDate;

  bool isHalfDay = false;
  String error = "";

  final reasonController =
      TextEditingController();

  Future<void> pickFromDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      setState(() => fromDate = date);
    }
  }

  Future<void> pickToDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      setState(() => toDate = date);
    }
  }

  void submit() {
    if (fromDate == null || toDate == null) {
      setState(() {
        error = "Please select dates";
      });
      return;
    }

    if (toDate!.isBefore(fromDate!)) {
      setState(() {
        error =
            "To Date cannot be before From Date";
      });
      return;
    }

    if (reasonController.text.trim().isEmpty) {
      setState(() {
        error = "Reason is required";
      });
      return;
    }

    widget.onSubmit(
      LeaveApplication(
        fromDate: fromDate!,
        toDate: toDate!,
        isHalfDay: isHalfDay,
        reason: reasonController.text,
        status: "Pending",
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Apply Leave"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: pickFromDate,
              child: Text(
                fromDate == null
                    ? "Select From Date"
                    : fromDate.toString().split(" ")[0],
              ),
            ),
            ElevatedButton(
              onPressed: pickToDate,
              child: Text(
                toDate == null
                    ? "Select To Date"
                    : toDate.toString().split(" ")[0],
              ),
            ),
            SwitchListTile(
              title: const Text("Half Day"),
              value: isHalfDay,
              onChanged: (value) {
                setState(() {
                  isHalfDay = value;
                });
              },
            ),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: "Reason",
              ),
            ),
            const SizedBox(height: 10),
            Text(
              error,
              style: const TextStyle(
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: submit,
          child: const Text("Submit"),
        ),
      ],
    );
  }
}