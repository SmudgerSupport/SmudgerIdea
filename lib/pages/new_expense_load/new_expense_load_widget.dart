import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'new_expense_load_model.dart';
export 'new_expense_load_model.dart';

class NewExpenseLoadWidget extends StatefulWidget {
  const NewExpenseLoadWidget({super.key});

  static String routeName = 'newExpenseLoad';
  static String routePath = '/newExpenseLoad';

  @override
  State<NewExpenseLoadWidget> createState() => _NewExpenseLoadWidgetState();
}

class _NewExpenseLoadWidgetState extends State<NewExpenseLoadWidget> {
  late NewExpenseLoadModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NewExpenseLoadModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      var expensesRecordReference =
          ExpensesRecord.createDoc(currentUserReference!);
      await expensesRecordReference.set({
        ...createExpensesRecordData(
          expenseDate: getCurrentTimestamp,
        ),
        ...mapToFirestore(
          {
            'created_at': FieldValue.serverTimestamp(),
          },
        ),
      });
      _model.expense = ExpensesRecord.getDocumentFromData({
        ...createExpensesRecordData(
          expenseDate: getCurrentTimestamp,
        ),
        ...mapToFirestore(
          {
            'created_at': DateTime.now(),
          },
        ),
      }, expensesRecordReference);
      if (valueOrDefault<bool>(currentUserDocument?.paye, false)) {
        context.pushNamed(
          PAYEcategoryPageWidget.routeName,
          queryParameters: {
            'expense': serializeParam(
              _model.expense?.reference,
              ParamType.DocumentReference,
            ),
          }.withoutNulls,
        );
      } else {
        context.pushNamed(
          SEcategoryPageWidget.routeName,
          queryParameters: {
            'expense': serializeParam(
              _model.expense?.reference,
              ParamType.DocumentReference,
            ),
          }.withoutNulls,
        );
      }
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Theme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [],
          ),
        ),
      ),
    );
  }
}
