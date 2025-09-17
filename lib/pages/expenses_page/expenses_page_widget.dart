import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/components/offset_x_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'expenses_page_model.dart';
export 'expenses_page_model.dart';

class ExpensesPageWidget extends StatefulWidget {
  const ExpensesPageWidget({super.key});

  static String routeName = 'expensesPage';
  static String routePath = '/expensesPage';

  @override
  State<ExpensesPageWidget> createState() => _ExpensesPageWidgetState();
}

class _ExpensesPageWidgetState extends State<ExpensesPageWidget> {
  late ExpensesPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ExpensesPageModel());

    _model.deductibleSwitchValue = false;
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
          List<ExpensesRecord> expensesPageExpensesRecordList = snapshot;
          if (_model.expensesPagePreviousSnapshot != null &&
              !const ListEquality(ExpensesRecordDocumentEquality()).equals(
                  expensesPageExpensesRecordList,
                  _model.expensesPagePreviousSnapshot)) {
            () async {
              await currentUserReference!.update(createUsersRecordData(
                totalCosts: (List<double> cost) {
                  return cost.isEmpty
                      ? 0.0
                      : cost.reduce((a, b) => a + b).toDouble();
                }(expensesPageExpensesRecordList.map((e) => e.cost).toList()),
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
                    expensesPageExpensesRecordList.map((e) => e.cost).toList(),
                    expensesPageExpensesRecordList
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
                    expensesPageExpensesRecordList.map((e) => e.cost).toList(),
                    expensesPageExpensesRecordList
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
                    expensesPageExpensesRecordList.map((e) => e.miles).toList(),
                    expensesPageExpensesRecordList
                        .map((e) => e.deductible)
                        .toList()),
              ));

              safeSetState(() {});
            }();
          }
          _model.expensesPagePreviousSnapshot = snapshot;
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
        List<ExpensesRecord> expensesPageExpensesRecordList = snapshot.data!;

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
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(40.0, 100.0, 40.0, 100.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              height: 60.0,
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .secondaryBackground,
                                borderRadius: BorderRadius.circular(14.0),
                              ),
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 0.0, 5.0, 0.0),
                                    child: Switch.adaptive(
                                      value: _model.deductibleSwitchValue!,
                                      onChanged: (newValue) async {
                                        safeSetState(() => _model
                                            .deductibleSwitchValue = newValue!);
                                        if (newValue!) {
                                          _model.deductibleornot = true;
                                          safeSetState(() {});
                                        } else {
                                          _model.deductibleornot = null;
                                          safeSetState(() {});
                                        }
                                      },
                                      activeColor:
                                          Theme.of(context).tertiary,
                                      activeTrackColor:
                                          Theme.of(context).tertiary,
                                      inactiveTrackColor:
                                          Theme.of(context).primary,
                                      inactiveThumbColor:
                                          Theme.of(context)
                                              .secondaryBackground,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      final _datePicked1Date =
                                          await showDatePicker(
                                        context: context,
                                        initialDate:
                                            (_model.dateFrom ?? DateTime.now()),
                                        firstDate: DateTime(1900),
                                        lastDate: DateTime(2050),
                                        builder: (context, child) {
                                          return wrapInMaterialDatePickerTheme(
                                            context,
                                            child!,
                                            headerBackgroundColor:
                                                Theme.of(context)
                                                    .primaryText,
                                            headerForegroundColor:
                                                Theme.of(context)
                                                    .primaryBackground,
                                            headerTextStyle: Theme
                                                    .of(context)
                                                .headlineLarge
                                                .override(
                                                  font: GoogleFonts.openSans(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        Theme.of(
                                                                context)
                                                            .headlineLarge
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 32.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      Theme.of(
                                                              context)
                                                          .headlineLarge
                                                          .fontStyle,
                                                ),
                                            pickerBackgroundColor:
                                                Theme.of(context)
                                                    .secondaryBackground,
                                            pickerForegroundColor:
                                                Theme.of(context)
                                                    .primaryText,
                                            selectedDateTimeBackgroundColor:
                                                Theme.of(context)
                                                    .primaryText,
                                            selectedDateTimeForegroundColor:
                                                Theme.of(context)
                                                    .primaryBackground,
                                            actionButtonForegroundColor:
                                                Theme.of(context)
                                                    .primaryText,
                                            iconSize: 24.0,
                                          );
                                        },
                                      );

                                      if (_datePicked1Date != null) {
                                        safeSetState(() {
                                          _model.datePicked1 = DateTime(
                                            _datePicked1Date.year,
                                            _datePicked1Date.month,
                                            _datePicked1Date.day,
                                          );
                                        });
                                      } else if (_model.datePicked1 != null) {
                                        safeSetState(() {
                                          _model.datePicked1 = _model.dateFrom;
                                        });
                                      }
                                      _model.dateFrom = _model.datePicked1;
                                      safeSetState(() {});
                                    },
                                    child: Container(
                                      width: 90.0,
                                      height: 30.0,
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .primary,
                                        borderRadius:
                                            BorderRadius.circular(14.0),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          dateTimeFormat(
                                              "d/M/y", _model.datePicked1),
                                          'Date From',
                                        ),
                                        style: Theme.of(context)
                                            .bodySmall
                                            .override(
                                              font: GoogleFonts.openSans(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    Theme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                              color:
                                                  Theme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 20.0, 0.0),
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        final _datePicked2Date =
                                            await showDatePicker(
                                          context: context,
                                          initialDate:
                                              (_model.dateTo ?? DateTime.now()),
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime(2050),
                                          builder: (context, child) {
                                            return wrapInMaterialDatePickerTheme(
                                              context,
                                              child!,
                                              headerBackgroundColor:
                                                  Theme.of(context)
                                                      .primaryText,
                                              headerForegroundColor:
                                                  Theme.of(context)
                                                      .primaryBackground,
                                              headerTextStyle: Theme
                                                      .of(context)
                                                  .headlineLarge
                                                  .override(
                                                    font: GoogleFonts.openSans(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          Theme.of(
                                                                  context)
                                                              .headlineLarge
                                                              .fontStyle,
                                                    ),
                                                    fontSize: 32.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        Theme.of(
                                                                context)
                                                            .headlineLarge
                                                            .fontStyle,
                                                  ),
                                              pickerBackgroundColor:
                                                  Theme.of(context)
                                                      .secondaryBackground,
                                              pickerForegroundColor:
                                                  Theme.of(context)
                                                      .primaryText,
                                              selectedDateTimeBackgroundColor:
                                                  Theme.of(context)
                                                      .primaryText,
                                              selectedDateTimeForegroundColor:
                                                  Theme.of(context)
                                                      .primaryBackground,
                                              actionButtonForegroundColor:
                                                  Theme.of(context)
                                                      .primaryText,
                                              iconSize: 24.0,
                                            );
                                          },
                                        );

                                        if (_datePicked2Date != null) {
                                          safeSetState(() {
                                            _model.datePicked2 = DateTime(
                                              _datePicked2Date.year,
                                              _datePicked2Date.month,
                                              _datePicked2Date.day,
                                            );
                                          });
                                        } else if (_model.datePicked2 != null) {
                                          safeSetState(() {
                                            _model.datePicked2 = _model.dateTo;
                                          });
                                        }
                                        _model.dateTo = functions
                                            .oneDayExtra(_model.datePicked2!);
                                        safeSetState(() {});
                                      },
                                      child: Container(
                                        width: 90.0,
                                        height: 30.0,
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .primary,
                                          borderRadius:
                                              BorderRadius.circular(14.0),
                                        ),
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Text(
                                          valueOrDefault<String>(
                                            dateTimeFormat(
                                                "d/M/y", _model.datePicked2),
                                            'Date To',
                                          ),
                                          style: Theme.of(context)
                                              .bodySmall
                                              .override(
                                                font: GoogleFonts.openSans(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      Theme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    Theme.of(context)
                                                        .primaryText,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    Theme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(),
                                child: StreamBuilder<List<ExpensesRecord>>(
                                  stream: queryExpensesRecord(
                                    parent: currentUserReference,
                                    queryBuilder: (expensesRecord) =>
                                        expensesRecord
                                            .where(
                                              'deductible',
                                              isEqualTo: _model.deductibleornot,
                                            )
                                            .where(
                                              'created_at',
                                              isGreaterThanOrEqualTo:
                                                  _model.dateFrom,
                                            )
                                            .where(
                                              'created_at',
                                              isLessThanOrEqualTo:
                                                  _model.dateTo,
                                            )
                                            .orderBy('created_at',
                                                descending: true),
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
                                        listViewExpensesRecordList =
                                        snapshot.data!;

                                    return ListView.builder(
                                      padding: EdgeInsets.zero,
                                      primary: false,
                                      scrollDirection: Axis.vertical,
                                      itemCount:
                                          listViewExpensesRecordList.length,
                                      itemBuilder: (context, listViewIndex) {
                                        final listViewExpensesRecord =
                                            listViewExpensesRecordList[
                                                listViewIndex];
                                        return OffsetXWidget(
                                          key: Key(
                                              'Key5x0_${listViewIndex}_of_${listViewExpensesRecordList.length}'),
                                          parameter1:
                                              listViewExpensesRecord.category,
                                          parameter2:
                                              listViewExpensesRecord.userTitle,
                                          parameter3: dateTimeFormat("d/M/y",
                                              listViewExpensesRecord.createdAt),
                                          parameter4: formatNumber(
                                            listViewExpensesRecord.cost,
                                            formatType: FormatType.decimal,
                                            decimalType:
                                                DecimalType.periodDecimal,
                                            currency: '£',
                                          ),
                                          parameter5:
                                              listViewExpensesRecord.reference,
                                          deductible:
                                              listViewExpensesRecord.deductible,
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: wrapWithModel(
                    model: _model.navbarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: NavbarWidget(
                      page: 'expensesPage',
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
