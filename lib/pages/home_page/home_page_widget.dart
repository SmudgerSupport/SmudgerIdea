import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/download_expenses_widget.dart';
import '/components/navbar_widget.dart';
import '/components/offset_x_widget.dart';
import '/components/subscribe_pop_up_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'homePage';
  static String routePath = '/homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await queryUsersRecordOnce(
        singleRecord: true,
      ).then((s) => s.firstOrNull);
      if (valueOrDefault<bool>(
              currentUserDocument?.privacyPolicyAndTermsOfService, false) ==
          false) {
        context.pushNamed(TermsPolicyPageWidget.routeName);
      }
      if ((currentUserDocument?.resetCarMiles == null) ||
          (currentUserDocument!.resetCarMiles! < functions.thisTaxYear()!)) {
        await currentUserReference!.update(createUsersRecordData(
          totalCarMiles: 0,
          resetCarMiles: getCurrentTimestamp,
        ));
      }
      _model.dateRange = functions.allTime();
      safeSetState(() {});
    });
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
        queryBuilder: (expensesRecord) => expensesRecord
            .where(
              'created_at',
              isGreaterThanOrEqualTo: _model.dateRange,
            )
            .orderBy('created_at', descending: true),
      )..listen((snapshot) {
          List<ExpensesRecord> homePageExpensesRecordList = snapshot;
          if (_model.homePagePreviousSnapshot != null &&
              !const ListEquality(ExpensesRecordDocumentEquality()).equals(
                  homePageExpensesRecordList,
                  _model.homePagePreviousSnapshot)) {
            () async {
              await currentUserReference!.update(createUsersRecordData(
                totalCosts: (List<double> cost) {
                  return cost.isEmpty
                      ? 0.0
                      : cost.reduce((a, b) => a + b).toDouble();
                }(homePageExpensesRecordList.map((e) => e.cost).toList()),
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
                    homePageExpensesRecordList.map((e) => e.cost).toList(),
                    homePageExpensesRecordList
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
                    homePageExpensesRecordList.map((e) => e.cost).toList(),
                    homePageExpensesRecordList
                        .map((e) => e.deductible)
                        .toList()),
                totalRefundEstimate: (valueOrDefault(
                            currentUserDocument?.totalDeductible, 0.0) *
                        (valueOrDefault(currentUserDocument?.taxBracket, 0) /
                            100))
                    .toDouble(),
                expensesNumber: homePageExpensesRecordList.length,
              ));
              if (currentUserDocument!.monthlyReimbursementReset! <
                  functions.startOfCurrentMonth()!) {
                await currentUserReference!.update(createUsersRecordData(
                  monthlyReimbursementRemaining: valueOrDefault(
                      currentUserDocument?.monthlyReimbursementAmount, 0.0),
                  monthlyReimbursementReset: getCurrentTimestamp,
                ));
              }

              safeSetState(() {});
            }();
          }
          _model.homePagePreviousSnapshot = snapshot;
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
        List<ExpensesRecord> homePageExpensesRecordList = snapshot.data!;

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
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 100.0),
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              40.0, 150.0, 40.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 40.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.5,
                                        decoration: BoxDecoration(),
                                        child: AuthUserStreamWidget(
                                          builder: (context) => Text(
                                            valueOrDefault(
                                                            currentUserDocument
                                                                ?.fullName,
                                                            '') !=
                                                        null &&
                                                    valueOrDefault(
                                                            currentUserDocument
                                                                ?.fullName,
                                                            '') !=
                                                        ''
                                                ? 'Welcome back, ${valueOrDefault(currentUserDocument?.firstName, '')} 👋'
                                                : 'Welcome back 👋',
                                            textAlign: TextAlign.start,
                                            style: Theme.of(context)
                                                .headlineSmall
                                                .override(
                                                  font: GoogleFonts.openSans(
                                                    fontWeight:
                                                        Theme.of(
                                                                context)
                                                            .headlineSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        Theme.of(
                                                                context)
                                                            .headlineSmall
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      Theme.of(
                                                              context)
                                                          .headlineSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      Theme.of(
                                                              context)
                                                          .headlineSmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 20.0),
                                child: DropDown<String>(
                                  controller: _model.dropDownValueController ??=
                                      FormFieldController<String>(
                                    _model.dropDownValue ??= 'All Time',
                                  ),
                                  options: [
                                    'Today',
                                    'Past Week',
                                    'Past Month',
                                    'This Tax Year',
                                    'All Time'
                                  ],
                                  onChanged: (val) async {
                                    safeSetState(
                                        () => _model.dropDownValue = val);
                                    _model.dateRange = () {
                                      if (_model.dropDownValue == 'Today') {
                                        return functions.today();
                                      } else if (_model.dropDownValue ==
                                          'Past Week') {
                                        return functions.oneWeekAgo();
                                      } else if (_model.dropDownValue ==
                                          'Past Month') {
                                        return functions.oneMonthAgo();
                                      } else if (_model.dropDownValue ==
                                          'This Tax Year') {
                                        return functions.thisTaxYear();
                                      } else if (_model.dropDownValue ==
                                          'All Time') {
                                        return functions.allTime();
                                      } else {
                                        return functions.allTime();
                                      }
                                    }();
                                    safeSetState(() {});
                                  },
                                  width: 200.0,
                                  height: 54.0,
                                  maxHeight: 300.0,
                                  textStyle: Theme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.openSans(
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: Theme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: Theme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: Theme.of(context)
                                        .secondaryText,
                                    size: 24.0,
                                  ),
                                  fillColor:
                                      Theme.of(context).primary,
                                  elevation: 0.0,
                                  borderColor: Colors.transparent,
                                  borderWidth: 0.0,
                                  borderRadius: 14.0,
                                  margin: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 20.0, 0.0),
                                  hidesUnderline: true,
                                  isOverButton: false,
                                  isSearchable: false,
                                  isMultiSelect: false,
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
                                        20.0, 20.0, 20.0, 20.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 10.0, 2.0, 0.0),
                                              child: Text(
                                                '£',
                                                style: Theme.of(
                                                        context)
                                                    .headlineSmall
                                                    .override(
                                                      font:
                                                          GoogleFonts.openSans(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .headlineSmall
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          Theme.of(
                                                                  context)
                                                              .headlineSmall
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) => Text(
                                                formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.totalRefundEstimate,
                                                      0.0),
                                                  formatType: FormatType.custom,
                                                  format: '###,###.00',
                                                  locale: '',
                                                ),
                                                style: Theme.of(
                                                        context)
                                                    .displayMedium
                                                    .override(
                                                      font:
                                                          GoogleFonts.openSans(
                                                        fontWeight:
                                                            Theme.of(
                                                                    context)
                                                                .displayMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .displayMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          Theme.of(
                                                                  context)
                                                              .displayMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          Theme.of(
                                                                  context)
                                                              .displayMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 20.0),
                                          child: Text(
                                            'Current Estimated Refund',
                                            style: Theme.of(context)
                                                .labelSmall
                                                .override(
                                                  font: GoogleFonts.openSans(
                                                    fontWeight:
                                                        Theme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        Theme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      Theme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      Theme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 10.0),
                                          child: AuthUserStreamWidget(
                                            builder: (context) =>
                                                LinearPercentIndicator(
                                              percent: (valueOrDefault(
                                                          currentUserDocument
                                                              ?.totalDeductible,
                                                          0.0) /
                                                      (valueOrDefault(
                                                              currentUserDocument
                                                                  ?.totalDeductible,
                                                              0.0) +
                                                          valueOrDefault(
                                                              currentUserDocument
                                                                  ?.totalNonDeductible,
                                                              0.0)))
                                                  .clamp(0.0, 1.0),
                                              lineHeight: 6.0,
                                              animation: true,
                                              animateFromLastPercent: true,
                                              progressColor:
                                                  Theme.of(context)
                                                      .primaryText,
                                              backgroundColor:
                                                  Theme.of(context)
                                                      .primary,
                                              barRadius: Radius.circular(20.0),
                                              padding: EdgeInsets.zero,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 10.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                10.0, 0.0),
                                                    child: Container(
                                                      width: 6.0,
                                                      height: 6.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Theme.of(
                                                                    context)
                                                                .primaryText,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(14.0),
                                                      ),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Deductible',
                                                    style: Theme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .openSans(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontStyle:
                                                                Theme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                              AuthUserStreamWidget(
                                                builder: (context) => Text(
                                                  formatNumber(
                                                    valueOrDefault(
                                                        currentUserDocument
                                                            ?.totalDeductible,
                                                        0.0),
                                                    formatType:
                                                        FormatType.decimal,
                                                    decimalType: DecimalType
                                                        .periodDecimal,
                                                    currency: '£',
                                                  ),
                                                  style: Theme.of(
                                                          context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts
                                                            .openSans(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 10.0, 0.0),
                                                  child: Container(
                                                    width: 6.0,
                                                    height: 6.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          Theme.of(
                                                                  context)
                                                              .primary,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14.0),
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  'Non-Deductible',
                                                  style: Theme.of(
                                                          context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts
                                                            .openSans(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ],
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) => Text(
                                                formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.totalNonDeductible,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                ),
                                                style: Theme.of(
                                                        context)
                                                    .bodySmall
                                                    .override(
                                                      font:
                                                          GoogleFonts.openSans(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          Theme.of(
                                                                  context)
                                                              .bodySmall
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
                              Builder(
                                builder: (context) => Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      final isEntitled = await revenue_cat
                                              .isEntitled('smudgerpro') ??
                                          false;
                                      if (!isEntitled) {
                                        await revenue_cat.loadOfferings();
                                      }

                                      if (isEntitled) {
                                        var expensesRecordReference =
                                            ExpensesRecord.createDoc(
                                                currentUserReference!);
                                        await expensesRecordReference.set({
                                          ...createExpensesRecordData(
                                            expenseDate: getCurrentTimestamp,
                                            expenseReference: functions
                                                .generateExpenseReference(),
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'created_at':
                                                  FieldValue.serverTimestamp(),
                                            },
                                          ),
                                        });
                                        _model.expense =
                                            ExpensesRecord.getDocumentFromData({
                                          ...createExpensesRecordData(
                                            expenseDate: getCurrentTimestamp,
                                            expenseReference: functions
                                                .generateExpenseReference(),
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'created_at': DateTime.now(),
                                            },
                                          ),
                                        }, expensesRecordReference);
                                        if (valueOrDefault<bool>(
                                            currentUserDocument?.paye, false)) {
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
                                      } else {
                                        await showDialog(
                                          context: context,
                                          builder: (dialogContext) {
                                            return Dialog(
                                              elevation: 0,
                                              insetPadding: EdgeInsets.zero,
                                              backgroundColor:
                                                  Colors.transparent,
                                              alignment:
                                                  AlignmentDirectional(0.0, 0.0)
                                                      .resolve(
                                                          Directionality.of(
                                                              context)),
                                              child: GestureDetector(
                                                onTap: () {
                                                  FocusScope.of(dialogContext)
                                                      .unfocus();
                                                  FocusManager
                                                      .instance.primaryFocus
                                                      ?.unfocus();
                                                },
                                                child: SubscribePopUpWidget(),
                                              ),
                                            );
                                          },
                                        );
                                      }

                                      safeSetState(() {});
                                    },
                                    text: 'Add New Expense',
                                    options: FFButtonOptions(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      height: 54.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: Theme.of(context)
                                          .primaryText,
                                      textStyle: Theme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.openSans(
                                              fontWeight:
                                                  Theme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(14.0),
                                    ),
                                  ),
                                ),
                              ),
                              Builder(
                                builder: (context) => Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      await showDialog(
                                        context: context,
                                        builder: (dialogContext) {
                                          return Dialog(
                                            elevation: 0,
                                            insetPadding: EdgeInsets.zero,
                                            backgroundColor: Colors.transparent,
                                            alignment: AlignmentDirectional(
                                                    0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                            child: GestureDetector(
                                              onTap: () {
                                                FocusScope.of(dialogContext)
                                                    .unfocus();
                                                FocusManager
                                                    .instance.primaryFocus
                                                    ?.unfocus();
                                              },
                                              child: DownloadExpensesWidget(),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    text: 'Download Expenses',
                                    options: FFButtonOptions(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      height: 54.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color:
                                          Theme.of(context).primary,
                                      textStyle: Theme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.openSans(
                                              fontWeight:
                                                  Theme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: Theme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(14.0),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 40.0, 0.0, 20.0),
                                child: Text(
                                  'Expenses',
                                  style: Theme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.openSans(
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: Theme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: Theme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 20.0),
                                child: StreamBuilder<List<ExpensesRecord>>(
                                  stream: queryExpensesRecord(
                                    parent: currentUserReference,
                                    queryBuilder: (expensesRecord) =>
                                        expensesRecord
                                            .where(
                                              'created_at',
                                              isGreaterThanOrEqualTo:
                                                  _model.dateRange,
                                            )
                                            .orderBy('created_at',
                                                descending: true),
                                    limit: 10,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              Theme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<ExpensesRecord>
                                        columnExpensesRecordList =
                                        snapshot.data!;

                                    return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: List.generate(
                                          columnExpensesRecordList.length,
                                          (columnIndex) {
                                        final columnExpensesRecord =
                                            columnExpensesRecordList[
                                                columnIndex];
                                        return OffsetXWidget(
                                          key: Key(
                                              'Keyynv_${columnIndex}_of_${columnExpensesRecordList.length}'),
                                          parameter1:
                                              columnExpensesRecord.category,
                                          parameter2:
                                              columnExpensesRecord.userTitle,
                                          parameter3: dateTimeFormat("d/M/y",
                                              columnExpensesRecord.createdAt),
                                          parameter4: valueOrDefault<String>(
                                            formatNumber(
                                              columnExpensesRecord.cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            ),
                                            '£0.00',
                                          ),
                                          parameter5:
                                              columnExpensesRecord.reference,
                                          deductible:
                                              columnExpensesRecord.deductible,
                                        );
                                      }),
                                    );
                                  },
                                ),
                              ),
                            ],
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
                      page: 'homePage',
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
