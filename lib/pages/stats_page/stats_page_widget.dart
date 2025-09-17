import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'stats_page_model.dart';
export 'stats_page_model.dart';

class StatsPageWidget extends StatefulWidget {
  const StatsPageWidget({super.key});

  static String routeName = 'statsPage';
  static String routePath = '/statsPage';

  @override
  State<StatsPageWidget> createState() => _StatsPageWidgetState();
}

class _StatsPageWidgetState extends State<StatsPageWidget> {
  late StatsPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatsPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ExpensesRecord>>(
      stream: queryExpensesRecord(
        parent: currentUserReference,
        queryBuilder: (expensesRecord) =>
            expensesRecord.orderBy('created_at', descending: true),
      )..listen((snapshot) {
          List<ExpensesRecord> statsPageExpensesRecordList = snapshot;
          if (_model.statsPagePreviousSnapshot != null &&
              !const ListEquality(ExpensesRecordDocumentEquality()).equals(
                  statsPageExpensesRecordList,
                  _model.statsPagePreviousSnapshot)) {
            () async {
              await currentUserReference!.update(createUsersRecordData(
                totalCosts: (List<double> cost) {
                  return cost.isEmpty
                      ? 0.0
                      : cost.reduce((a, b) => a + b).toDouble();
                }(statsPageExpensesRecordList.map((e) => e.cost).toList()),
              ));

              await currentUserReference!.update(createUsersRecordData(
                totalDeductible: (List<double> cost, List<bool> deductible) {
                  return cost
                          .asMap()
                          .entries
                          .where((entry) => deductible[entry.key] == true)
                          .map((entry) => entry.value as num)
                          .isEmpty
                      ? 0.0
                      : cost
                          .asMap()
                          .entries
                          .where((entry) => deductible[entry.key] == true)
                          .map((entry) => entry.value as num)
                          .reduce((a, b) => a + b)
                          .toDouble();
                }(
                    statsPageExpensesRecordList.map((e) => e.cost).toList(),
                    statsPageExpensesRecordList
                        .map((e) => e.deductible)
                        .toList()),
              ));

              await currentUserReference!.update(createUsersRecordData(
                totalNonDeductible: (List<double> cost, List<bool> deductible) {
                  return cost
                          .asMap()
                          .entries
                          .where((entry) => deductible[entry.key] == false)
                          .map((entry) => entry.value as num)
                          .isEmpty
                      ? 0.0
                      : cost
                          .asMap()
                          .entries
                          .where((entry) => deductible[entry.key] == false)
                          .map((entry) => entry.value as num)
                          .reduce((a, b) => a + b)
                          .toDouble();
                }(
                    statsPageExpensesRecordList.map((e) => e.cost).toList(),
                    statsPageExpensesRecordList
                        .map((e) => e.deductible)
                        .toList()),
                totalRefundEstimate: (valueOrDefault(
                            currentUserDocument?.totalDeductible, 0.0) *
                        (valueOrDefault(currentUserDocument?.taxBracket, 0) /
                            100))
                    .toDouble(),
                totalCarMiles: (List<int> miles, List<bool> deductible) {
                  return miles
                          .asMap()
                          .entries
                          .where((entry) => deductible[entry.key] == true)
                          .map((entry) => entry.value as int)
                          .isEmpty
                      ? 0
                      : miles
                          .asMap()
                          .entries
                          .where((entry) => deductible[entry.key] == true)
                          .map((entry) => entry.value as int)
                          .reduce((a, b) => a + b);
                }(
                    statsPageExpensesRecordList.map((e) => e.miles).toList(),
                    statsPageExpensesRecordList
                        .map((e) => e.deductible)
                        .toList()),
              ));

              safeSetState(() {});
            }();
          }
          _model.statsPagePreviousSnapshot = snapshot;
        }),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Theme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<ExpensesRecord> statsPageExpensesRecordList = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Theme.of(context).primaryBackground,
            body: Stack(
              children: [
                ListView(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 0.0, 0.0, 100.0),
                        child: Container(
                          decoration: BoxDecoration(),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                40.0, 100.0, 40.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(14.0),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 30.0, 20.0, 30.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 20.0),
                                                child: Text(
                                                  'Don’t miss out on money that’s yours! 💸',
                                                  style: Theme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        font: GoogleFonts
                                                            .openSans(
                                                          fontWeight:
                                                              Theme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            Theme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 20.0),
                                                child: AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    valueOrDefault<bool>(
                                                                currentUserDocument
                                                                    ?.paye,
                                                                false) ==
                                                            true
                                                        ? 'When you’re on PAYE, most of your tax is taken care of automatically, but that doesn’t mean HMRC will know what you’ve spent. Things like travel to temporary postings, cleaning your uniform, or essential kit can all be eligible for tax relief, but only if you’ve kept a record. Logging your expenses means you can prove what you’re owed, whether it’s getting reimbursed by your employer or knocking a chunk off your tax bill at the end of the year.'
                                                        : 'Running your own business means you’re already spinning a lot of plates. Every meal on the go, every train ticket, every bit of equipment you buy can reduce your taxable profit, but only if you’ve got it logged. Forgetting even a few here and there adds up to paying more tax than you should. Smudger makes it easy to record, justify, and store everything.',
                                                    style: Theme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .openSans(
                                                            fontWeight:
                                                                Theme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                Theme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              Theme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(14.0),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 30.0, 20.0, 30.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 20.0),
                                                child: Text(
                                                  'Record. Decide. Claim. 📷',
                                                  style: Theme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        font: GoogleFonts
                                                            .openSans(
                                                          fontWeight:
                                                              Theme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            Theme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Text(
                                                'Smudger walks you through logging an expense step by step: snap a receipt, add the basics, and answer a couple of quick questions. It then works out whether it’s claimable and stores the evidence, along with the “why”, so you’ve always got your back covered. Think of it as your no-stress expenses buddy.',
                                                style: Theme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font:
                                                          GoogleFonts.openSans(
                                                        fontWeight:
                                                            Theme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          Theme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          Theme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 40.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(14.0),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 30.0, 20.0, 30.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 20.0),
                                                child: AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    valueOrDefault<bool>(
                                                                currentUserDocument
                                                                    ?.paye,
                                                                false) ==
                                                            true
                                                        ? 'Turn records into refunds. 🔥'
                                                        : 'Turn records into tax savings. 🔥',
                                                    style: Theme.of(
                                                            context)
                                                        .titleLarge
                                                        .override(
                                                          font: GoogleFonts
                                                              .openSans(
                                                            fontWeight:
                                                                Theme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .fontWeight,
                                                            fontStyle:
                                                                Theme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              Theme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 20.0),
                                                child: Text(
                                                  'When it’s time to hand things over, just hit download and Smudger packages your records into a neat PDF or CSV. Every expense comes with built-in justification and all the required information so your accountant, tax agent, or HMRC can see exactly what’s what. No spreadsheets, no headaches, just everything ready to go.',
                                                  style: Theme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .openSans(
                                                          fontWeight:
                                                              Theme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            Theme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: wrapWithModel(
                    model: _model.navbarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: NavbarWidget(
                      page: 'statsPage',
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
