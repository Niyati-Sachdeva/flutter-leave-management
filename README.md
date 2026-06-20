# Staff Leave Management

A Flutter application developed as part of the Flutter Developer Internship Assignment.

## Overview

This application allows staff members to:

- View their leave balance summary
- Check previously submitted leave applications
- View leave status (Approved, Pending, Rejected)
- Apply for new leave requests
- Validate leave application details before submission

Mock data and local state management have been used as per the assignment requirements.

---

## Features

### Leave Summary Dashboard
Displays:

- Total Allowed Leaves
- Leaves Taken
- Remaining Leave Balance

### Leave History
View previously submitted leave applications with:

- Leave dates
- Leave reason
- Leave type (Half Day / Full Day)
- Status chips:
  - Approved
  - Pending
  - Rejected

### Apply Leave
Users can:

- Select From Date
- Select To Date
- Choose Half Day or Full Day
- Enter Leave Reason
- Submit a new leave application

### Validation

The application validates:

- Dates must be selected
- To Date cannot be before From Date
- Reason field cannot be empty

Successful submissions are added to the top of the leave history list with a default status of **Pending**.

---

## Project Structure

```text
lib/
│
├── main.dart
│
├── models/
│   └── leave_application.dart
│
├── screens/
│   └── leave_screen.dart
│
└── widgets/
    ├── summary_card.dart
    └── leave_form_dialog.dart
```

---

## Technologies Used

- Flutter
- Dart
- Material Design

---

## SDK Versions

Flutter: 3.41.4

Dart: 3.11.1

DevTools: 2.54.1

---

## Getting Started

### Clone Repository

```bash
git clone <repository-url>
```

### Install Dependencies

```bash
flutter pub get
```

### Run Application

```bash
flutter run
```

---

## Screenshots

Screenshots of the application have been included with the submission.

---

## Author

Niyati Sachdeva

Flutter Developer Internship Assignment Submission
