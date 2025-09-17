// Automatic  imports
import '/backend/backend.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:intl/intl.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:open_file/open_file.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Manual label overrides for known fields
final Map<String, String> fieldLabels = {
  "category": "Category",
  "type": "Type",
  "cost": "Cost",
  "postcode_start": "Postcode Start",
  "postcode_end": "Postcode End",
  "deductible": "Deductible",
  "deductible_reason": "Deductible Reason",
  "created_at": "Created At",
  "out_pocket": "Out of Pocket",
  "wholly_exclusively": "Wholly & Exclusively",
  "user_justification": "User Justification",
  "part_of_journey": "Part of Journey",
  "partial_reimbursed": "Partially Reimbursed",
  "non_reimbursed_cost": "Non-Reimbursed Cost",
  "non_permanent": "Non-Permanent",
  "receipt_image": "Receipt Image",
  "receipt_image_path": "Receipt Image Path",
  "expense_date": "Expense Date",
  "noFreeService": "No Free Service",
  "wfhWeeks": "WFH Weeks",
  "wfhMonths": "WFH Months",
  "wfhMandate": "WFH Mandate",
  "wfhHoursMonth": "WFH Hours per Month",
  "wfh_evidence": "WFH Evidence",
  "education_type": "Education Type",
  "education_relevancy": "Education Relevancy",
  "education_name": "Education Name",
  "insurance_type": "Insurance Type",
  "insurance_use": "Insurance Use",
  "insurance_percent": "Insurance Percentage",
  "initial_cost": "Initial Cost",
  "premises_solely_for_business": "Premises Solely for Business",
  "premises_expense_type": "Premises Expense Type",
  "premises_vital_expense": "Premises Vital Expense",
  "restaurant_name": "Restaurant Name",
  "hotel_name": "Hotel Name",
  "evidence_images": "Evidence Images",
  "journey_type": "Journey Type",
  "workplace_type": "Workplace Type",
  "reasonable_cost": "Reasonable Cost",
  "not_social_entertainment": "Not Social Entertainment",
  "not_near_home": "Not Near Home",
  "user_title": "User Title",
  "miles": "Miles",
  "vehicle_journey": "Vehicle Journey",
  "approved_subscription": "Approved Subscription",
  "subscription_name": "Subscription Name",
  "not_supplied": "Not Supplied",
  "not_vehicle": "Not Vehicle",
  "dual_usage": "Dual Usage",
  "dual_percentage": "Dual Percentage",
  "dual_actual_cost": "Dual Actual Cost",
  "notPPE": "Not PPE",
  "notClothing": "Not Clothing",
  "notEverydayUse": "Not Everyday Use",
  "evidence_images_path": "Evidence Images Path",
  "wfhExpenseType": "WFH Expense Type",
  "wfhStartDate": "WFH Start Date",
  "wfhEndDate": "WFH End Date",
  "wfhDays": "WFH Days",
  "wfhPercentUsage": "WFH Percent Usage",
  "wfhExpenseCost": "WFH Expense Cost",
  "wfhTotalRooms": "WFH Total Rooms",
  "wfhBusinessRooms": "WFH Business Rooms",
  "wfhBusinessRoomsName": "WFH Business Rooms Name",
  "wfhBusinessRoomPercentage": "WFH Business Room Percentage",
  "wfhFixedOrVariable": "WFH Fixed or Variable",
  "expenseReference": "Expense Reference",
  "travelReimbursement": "Travel Reimbursement",
};

// Fallback formatter: snake_case / camelCase → Title Case
String formatFieldName(String key) {
  if (fieldLabels.containsKey(key)) return fieldLabels[key]!;

  // Insert spaces before capital letters in camelCase
  final withSpaces = key.replaceAllMapped(
    RegExp(r'([a-z])([A-Z])'),
    (match) => '${match.group(1)} ${match.group(2)}',
  );

  // Replace underscores with spaces
  final cleaned = withSpaces.replaceAll('_', ' ');

  // Capitalize each word
  return cleaned
      .split(' ')
      .map((word) =>
          word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : '')
      .join(' ');
}

Future<void> createPDFTest(List<DocumentReference> docs) async {
  final Directory tempDir = await getTemporaryDirectory();
  final String tempPath = tempDir.path;

  final pw.Document pdf = pw.Document();
  final DateFormat dateFormatter = DateFormat('HH:mm dd/MM/yy');

  const String disclaimer = 'Disclaimer: Smudger is not providing tax advice. '
      'Users should consult HMRC or a qualified advisor before filing.';

  // Add a cover/title page
  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(
                "Smudger Expense Report",
                style: pw.TextStyle(
                  fontSize: 26,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                "Generated: ${dateFormatter.format(DateTime.now())}",
                style: pw.TextStyle(fontSize: 14, color: PdfColors.grey700),
              ),
            ],
          ),
        );
      },
    ),
  );

  // Fetch and process each document
  for (final docRef in docs) {
    final snapshot = await docRef.get();
    final data = snapshot.data() as Map<String, dynamic>?;

    if (data != null && data.isNotEmpty) {
      final filteredEntries =
          data.entries.where((entry) => entry.key != 'evidence_images');

      // --- Get expense reference for heading ---
      String expenseHeading = "Expense (Unknown)";
      if (data.containsKey("expenseReference") &&
          data["expenseReference"] != null) {
        final refValue = data["expenseReference"].toString();
        expenseHeading = "Expense ${refValue.replaceFirst("exp_", "")}";
      }

      // Format each entry into rows
      final rows = filteredEntries.map((entry) {
        final key = formatFieldName(entry.key);
        final value = entry.value;
        String formattedValue;

        if (value is DateTime) {
          formattedValue = dateFormatter.format(value);
        } else if (value is Timestamp) {
          formattedValue = dateFormatter.format(value.toDate());
        } else if (value is int || value is double) {
          if (value > 1000000000) {
            final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
            formattedValue = dateFormatter.format(date);
          } else {
            formattedValue = value.toString();
          }
        } else {
          formattedValue = value?.toString() ?? 'N/A';
        }

        return pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Container(
              width: 140,
              child: pw.Text(
                "$key:",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.Expanded(child: pw.Text(formattedValue)),
          ],
        );
      }).toList();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Section header using expenseReference
                pw.Text(
                  expenseHeading,
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 10),
                pw.Column(children: rows),
                pw.Divider(thickness: 1, color: PdfColors.grey400),
                pw.SizedBox(height: 10),
                pw.Align(
                  alignment: pw.Alignment.centerLeft,
                  child: pw.Text(
                    disclaimer,
                    style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
                  ),
                ),
                pw.Spacer(),
                pw.Align(
                  alignment: pw.Alignment.centerRight,
                  child: pw.Text(
                    "Page ${context.pageNumber}",
                    style: pw.TextStyle(fontSize: 10, color: PdfColors.grey600),
                  ),
                ),
              ],
            );
          },
        ),
      );
    }
  }

  // Save and open the PDF
  final String pdfPath = '$tempPath/Smudger_Expense_Report.pdf';
  final File file = File(pdfPath);
  await file.writeAsBytes(await pdf.save());
  OpenFile.open(pdfPath);
}
