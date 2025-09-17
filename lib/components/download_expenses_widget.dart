import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'download_expenses_model.dart';
export 'download_expenses_model.dart';

class DownloadExpensesWidget extends StatefulWidget {
  const DownloadExpensesWidget({super.key});

  @override
  State<DownloadExpensesWidget> createState() => _DownloadExpensesWidgetState();
}

class _DownloadExpensesWidgetState extends State<DownloadExpensesWidget> {
  late DownloadExpensesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DownloadExpensesModel());

    _model.deductibleSwitchValue = false;
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(35.0, 0.0, 35.0, 0.0),
        child: StreamBuilder<List<ExpensesRecord>>(
          stream: queryExpensesRecord(
            parent: currentUserReference,
            queryBuilder: (expensesRecord) => expensesRecord
                .where(
                  'deductible',
                  isEqualTo: _model.deductibleornot,
                )
                .where(
                  'created_at',
                  isGreaterThanOrEqualTo: _model.dateFrom,
                )
                .where(
                  'created_at',
                  isLessThanOrEqualTo: _model.dateTo,
                )
                .orderBy('created_at', descending: true),
          ),
          builder: (context, snapshot) {
            // Customize what your widget looks like when it's loading.
            if (!snapshot.hasData) {
              return Center(
                child: SizedBox(
                  width: 50.0,
                  height: 50.0,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).primary,
                    ),
                  ),
                ),
              );
            }
            List<ExpensesRecord> containerExpensesRecordList = snapshot.data!;

            return Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              decoration: BoxDecoration(
                color: Theme.of(context).secondaryBackground,
                borderRadius: BorderRadius.circular(14.0),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 40.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 10.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              Navigator.pop(context);
                            },
                            child: Icon(
                              Icons.clear_rounded,
                              color: Theme.of(context).primaryText,
                              size: 24.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 10.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 5.0, 0.0),
                            child: Switch.adaptive(
                              value: _model.deductibleSwitchValue!,
                              onChanged: (newValue) async {
                                safeSetState(() =>
                                    _model.deductibleSwitchValue = newValue!);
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
                              inactiveThumbColor: Theme.of(context)
                                  .secondaryBackground,
                            ),
                          ),
                          Text(
                            'Deductible Only',
                            style: Theme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.openSans(
                                    fontWeight: Theme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: Theme.of(context)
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
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 10.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                final _datePicked1Date = await showDatePicker(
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
                                      headerTextStyle: Theme.of(
                                              context)
                                          .headlineLarge
                                          .override(
                                            font: GoogleFonts.openSans(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .headlineLarge
                                                      .fontStyle,
                                            ),
                                            fontSize: 32.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                Theme.of(context)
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
                                  color: Theme.of(context).primary,
                                  borderRadius: BorderRadius.circular(14.0),
                                ),
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Text(
                                  valueOrDefault<String>(
                                    dateTimeFormat("d/M/y", _model.datePicked1),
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
                                        color: Theme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: Theme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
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
                                final _datePicked2Date = await showDatePicker(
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
                                      headerTextStyle: Theme.of(
                                              context)
                                          .headlineLarge
                                          .override(
                                            font: GoogleFonts.openSans(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .headlineLarge
                                                      .fontStyle,
                                            ),
                                            fontSize: 32.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                Theme.of(context)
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
                                _model.dateTo =
                                    functions.oneDayExtra(_model.datePicked2!);
                                safeSetState(() {});
                              },
                              child: Container(
                                width: 90.0,
                                height: 30.0,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).primary,
                                  borderRadius: BorderRadius.circular(14.0),
                                ),
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Text(
                                  valueOrDefault<String>(
                                    dateTimeFormat("d/M/y", _model.datePicked2),
                                    'Date To',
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
                                        color: Theme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: Theme.of(context)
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
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 10.0),
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Text(
                          'Download Expenses Records:',
                          style:
                              Theme.of(context).labelSmall.override(
                                    font: GoogleFonts.openSans(
                                      fontWeight: Theme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: Theme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: Theme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                      child: FFButtonWidget(
                        onPressed: () async {
                          await actions.createPDFTest(
                            containerExpensesRecordList
                                .map((e) => e.reference)
                                .toList(),
                          );
                        },
                        text: 'Download as PDF',
                        options: FFButtonOptions(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 54.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: Theme.of(context).primaryText,
                          textStyle:
                              Theme.of(context).titleSmall.override(
                                    font: GoogleFonts.openSans(
                                      fontWeight: Theme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: Theme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: Theme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(14.0),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                      child: FFButtonWidget(
                        onPressed: () async {
                          await actions.shareCSVFromDocs(
                            containerExpensesRecordList
                                .map((e) => e.reference)
                                .toList(),
                          );
                        },
                        text: 'Download as CSV',
                        options: FFButtonOptions(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 54.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: Theme.of(context).primary,
                          textStyle: Theme.of(context)
                              .titleSmall
                              .override(
                                font: GoogleFonts.openSans(
                                  fontWeight: Theme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: Theme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Theme.of(context).primaryText,
                                letterSpacing: 0.0,
                                fontWeight: Theme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: Theme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(14.0),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 10.0),
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Text(
                          'Download Expense Evidence:',
                          style:
                              Theme.of(context).labelSmall.override(
                                    font: GoogleFonts.openSans(
                                      fontWeight: Theme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: Theme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: Theme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                      child: FFButtonWidget(
                        onPressed: () async {
                          _model.flatEvidence = functions
                              .flattenEvidence(
                                  containerExpensesRecordList.toList())!
                              .toList()
                              .cast<String>();
                          _model.flatEvidenceNames = functions
                              .flattenEvidenceNames(
                                  containerExpensesRecordList.toList())!
                              .toList()
                              .cast<String>();
                          safeSetState(() {});
                          await actions.downloadAndZipEvidence(
                            _model.flatEvidence.toList(),
                            _model.flatEvidenceNames.toList(),
                          );
                        },
                        text: 'Download Images',
                        options: FFButtonOptions(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 54.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: Theme.of(context).primary,
                          textStyle: Theme.of(context)
                              .titleSmall
                              .override(
                                font: GoogleFonts.openSans(
                                  fontWeight: Theme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: Theme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Theme.of(context).primaryText,
                                letterSpacing: 0.0,
                                fontWeight: Theme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: Theme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(14.0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
