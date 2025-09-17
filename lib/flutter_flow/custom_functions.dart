import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';
import 'package:date_range_picker_marketplace_library_h3b4w8/flutter_flow/custom_functions.dart'
    as date_range_picker_marketplace_library_h3b4w8_functions;

String? newReturnurlString(String? imageURL) {
  return imageURL;
}

String? stringToString(String? urlString) {
  return urlString;
}

DateTime? oneWeekAgo() {
  final now = DateTime.now();
  final weekAgo = now.subtract(const Duration(days: 7));
  return DateTime(weekAgo.year, weekAgo.month, weekAgo.day);
}

DateTime? thisTaxYear() {
  return DateTime(2025, 4, 6);
}

DateTime? thisTaxYearEnd() {
  return DateTime(2026, 4, 5);
}

DateTime? allTime() {
  return DateTime(2019, 4, 6);
}

DateTime? today() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

DateTime? oneMonthAgo() {
  final now = DateTime.now();
  int year = now.year;
  int month = now.month - 1;

// Handle January case
  if (month == 0) {
    month = 12;
    year -= 1;
  }

// Handle days that don’t exist in the previous month (e.g., March 31 → Feb 28)
  int day = now.day;
  final lastDayOfPrevMonth = DateTime(year, month + 1, 0).day;
  if (day > lastDayOfPrevMonth) {
    day = lastDayOfPrevMonth;
  }

  return DateTime(year, month, day);
}

List<String>? flattenEvidence(List<ExpensesRecord>? expenses) {
  if (expenses == null || expenses.isEmpty) {
    return [];
  }

  // Extract all evidence_images lists and flatten them
  final flatUrls = expenses
      .where((e) => e.evidenceImages != null)
      .expand((e) => e.evidenceImages!)
      .toList();

  return flatUrls;
}

List<String>? flattenEvidenceNames(List<ExpensesRecord>? expenses) {
  if (expenses == null || expenses.isEmpty) {
    return [];
  }

  final List<String> names = [];

  for (final e in expenses) {
    if (e.evidenceImages != null) {
      // Repeat the expenseReference for each image in this expense
      names.addAll(List.filled(
          e.evidenceImages!.length, e.expenseReference ?? 'unknown'));
    }
  }

  return names;
}

String generateExpenseReference() {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final rand = math.Random(); // Use math.Random() if imported as 'as math'
  String randomPart =
      List.generate(6, (_) => chars[rand.nextInt(chars.length)]).join();
  return 'exp_$randomPart';
}

DateTime? startOfCurrentMonth() {
  final now = DateTime.now();
  // Return midnight on the first day of the current month
  return DateTime(now.year, now.month, 1);
}

DateTime oneDayExtra(DateTime datePicker) {
  return DateTime(
      datePicker.year, datePicker.month, datePicker.day, 23, 59, 59);
}
