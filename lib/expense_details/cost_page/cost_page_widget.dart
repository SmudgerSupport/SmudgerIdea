import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'cost_page_model.dart';
export 'cost_page_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class CostPageWidget extends StatefulWidget {
  const CostPageWidget({
    super.key,
    required this.expense,
  });

  final DocumentReference? expense;

  static String routeName = 'costPage';
  static String routePath = '/costPage';

  @override
  State<CostPageWidget> createState() => _CostPageWidgetState();
}

class _CostPageWidgetState extends State<CostPageWidget> {
  late CostPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CostPageModel());

    _model.costFieldTextController ??= TextEditingController();
    _model.costFieldFocusNode ??= FocusNode();

    _model.nameFieldTextController ??= TextEditingController();
    _model.nameFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ExpensesRecord>(
      stream: ExpensesRecord.getDocument(widget!.expense!),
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

        final costPageExpensesRecord = snapshot.data!;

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
                              40.0, 100.0, 40.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 40.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 20.0, 0.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          context.safePop();
                                        },
                                        child: Icon(
                                          Icons.arrow_back,
                                          color: Theme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 44.0, 0.0),
                                          child: LinearPercentIndicator(
                                            percent: 0.15,
                                            lineHeight: 6.0,
                                            animation: true,
                                            animateFromLastPercent: true,
                                            progressColor:
                                                Theme.of(context)
                                                    .primaryText,
                                            backgroundColor:
                                                Theme.of(context)
                                                    .primary,
                                            barRadius: Radius.circular(14.0),
                                            padding: EdgeInsets.zero,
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
                                child: Text(
                                  'How much did you spend on this expense?',
                                  textAlign: TextAlign.start,
                                  style: Theme.of(context)
                                      .headlineSmall
                                      .override(
                                        font: GoogleFonts.openSans(
                                          fontWeight:
                                              Theme.of(context)
                                                  .headlineSmall
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .headlineSmall
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: Theme.of(context)
                                            .headlineSmall
                                            .fontWeight,
                                        fontStyle: Theme.of(context)
                                            .headlineSmall
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              AuthUserStreamWidget(
                                builder: (context) => Text(
                                  (costPageExpensesRecord.category ==
                                              'workFromHome') &&
                                          (valueOrDefault<bool>(
                                                  currentUserDocument
                                                      ?.selfEmployed,
                                                  false) ==
                                              true)
                                      ? 'Make sure you add the full cost of the time-period you\'re claiming for.'
                                      : 'Make sure this matches your evidence. If you only paid for part of it yourself, we\'ll note it later.',
                                  textAlign: TextAlign.start,
                                  style: Theme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.openSans(
                                          fontWeight:
                                              Theme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: Theme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: Theme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 40.0, 0.0, 0.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 20.0),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 54.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    Theme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                              ),
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: TextFormField(
                                                controller: _model
                                                    .costFieldTextController,
                                                focusNode:
                                                    _model.costFieldFocusNode,
                                                autofocus: true,
                                                textCapitalization:
                                                    TextCapitalization.words,
                                                textInputAction:
                                                    TextInputAction.done,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  isDense: false,
                                                  hintText: '£0.00',
                                                  hintStyle:
                                                      Theme.of(
                                                              context)
                                                          .labelMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .openSans(
                                                              fontWeight:
                                                                  Theme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  Theme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                Theme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                Theme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                  enabledBorder:
                                                      InputBorder.none,
                                                  focusedBorder:
                                                      InputBorder.none,
                                                  errorBorder: InputBorder.none,
                                                  focusedErrorBorder:
                                                      InputBorder.none,
                                                  contentPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(20.0, 0.0,
                                                              20.0, 0.0),
                                                ),
                                                style: Theme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font:
                                                          GoogleFonts.openSans(
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontStyle:
                                                            Theme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontStyle:
                                                          Theme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                keyboardType:
                                                    const TextInputType
                                                        .numberWithOptions(
                                                        decimal: true),
                                                cursorColor:
                                                    Theme.of(context)
                                                        .primary,
                                                validator: _model
                                                    .costFieldTextControllerValidator
                                                    .asValidator(context),
                                                inputFormatters: [
                                                  if (!isAndroid && !isiOS)
                                                    TextInputFormatter
                                                        .withFunction((oldValue,
                                                            newValue) {
                                                      return TextEditingValue(
                                                        selection:
                                                            newValue.selection,
                                                        text: newValue.text
                                                            .toCapitalization(
                                                                TextCapitalization
                                                                    .words),
                                                      );
                                                    }),
                                                ],
                                              ),
                                            ),
                                          ),
                                          if ((costPageExpensesRecord
                                                      .category ==
                                                  'meal') ||
                                              (costPageExpensesRecord
                                                      .category ==
                                                  'hotels') ||
                                              ((costPageExpensesRecord
                                                          .category ==
                                                      'subscription') &&
                                                  valueOrDefault<bool>(
                                                      currentUserDocument
                                                          ?.selfEmployed,
                                                      false)))
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 20.0),
                                              child: AuthUserStreamWidget(
                                                builder: (context) => Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 54.0,
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14.0),
                                                  ),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: TextFormField(
                                                    controller: _model
                                                        .nameFieldTextController,
                                                    focusNode: _model
                                                        .nameFieldFocusNode,
                                                    autofocus: true,
                                                    textCapitalization:
                                                        TextCapitalization
                                                            .words,
                                                    textInputAction:
                                                        TextInputAction.done,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: false,
                                                      hintText: () {
                                                        if (costPageExpensesRecord
                                                                .category ==
                                                            'meal') {
                                                          return 'Restaurant Name';
                                                        } else if (costPageExpensesRecord
                                                                .category ==
                                                            'hotels') {
                                                          return 'Hotel Name';
                                                        } else if ((costPageExpensesRecord
                                                                    .category ==
                                                                'subscription') &&
                                                            valueOrDefault<
                                                                    bool>(
                                                                currentUserDocument
                                                                    ?.selfEmployed,
                                                                false)) {
                                                          return 'Subscription Name';
                                                        } else {
                                                          return '';
                                                        }
                                                      }(),
                                                      hintStyle:
                                                          Theme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .openSans(
                                                                  fontWeight: Theme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: Theme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: Theme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: Theme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                      enabledBorder:
                                                          InputBorder.none,
                                                      focusedBorder:
                                                          InputBorder.none,
                                                      errorBorder:
                                                          InputBorder.none,
                                                      focusedErrorBorder:
                                                          InputBorder.none,
                                                      contentPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
                                                    ),
                                                    style: Theme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .openSans(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                Theme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              Theme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                    cursorColor:
                                                        Theme.of(
                                                                context)
                                                            .primary,
                                                    validator: _model
                                                        .nameFieldTextControllerValidator
                                                        .asValidator(context),
                                                    inputFormatters: [
                                                      if (!isAndroid && !isiOS)
                                                        TextInputFormatter
                                                            .withFunction(
                                                                (oldValue,
                                                                    newValue) {
                                                          return TextEditingValue(
                                                            selection: newValue
                                                                .selection,
                                                            text: newValue.text
                                                                .toCapitalization(
                                                                    TextCapitalization
                                                                        .words),
                                                          );
                                                        }),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              final _datePickedDate =
                                                  await showDatePicker(
                                                context: context,
                                                initialDate:
                                                    getCurrentTimestamp,
                                                firstDate: DateTime(1900),
                                                lastDate: getCurrentTimestamp,
                                                builder: (context, child) {
                                                  return wrapInMaterialDatePickerTheme(
                                                    context,
                                                    child!,
                                                    headerBackgroundColor:
                                                        Theme.of(
                                                                context)
                                                            .primaryText,
                                                    headerForegroundColor:
                                                        Theme.of(
                                                                context)
                                                            .primaryBackground,
                                                    headerTextStyle:
                                                        Theme.of(
                                                                context)
                                                            .headlineLarge
                                                            .override(
                                                              font: GoogleFonts
                                                                  .openSans(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: Theme.of(
                                                                        context)
                                                                    .headlineLarge
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 32.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle: Theme
                                                                      .of(context)
                                                                  .headlineLarge
                                                                  .fontStyle,
                                                            ),
                                                    pickerBackgroundColor:
                                                        Theme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    pickerForegroundColor:
                                                        Theme.of(
                                                                context)
                                                            .primaryText,
                                                    selectedDateTimeBackgroundColor:
                                                        Theme.of(
                                                                context)
                                                            .primaryText,
                                                    selectedDateTimeForegroundColor:
                                                        Theme.of(
                                                                context)
                                                            .primaryBackground,
                                                    actionButtonForegroundColor:
                                                        Theme.of(
                                                                context)
                                                            .primaryText,
                                                    iconSize: 24.0,
                                                  );
                                                },
                                              );

                                              if (_datePickedDate != null) {
                                                safeSetState(() {
                                                  _model.datePicked = DateTime(
                                                    _datePickedDate.year,
                                                    _datePickedDate.month,
                                                    _datePickedDate.day,
                                                  );
                                                });
                                              } else if (_model.datePicked !=
                                                  null) {
                                                safeSetState(() {
                                                  _model.datePicked =
                                                      getCurrentTimestamp;
                                                });
                                              }
                                            },
                                            text: 'Change Date',
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 54.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  Theme.of(context)
                                                      .primary,
                                              textStyle: Theme.of(
                                                      context)
                                                  .titleSmall
                                                  .override(
                                                    font: GoogleFonts.openSans(
                                                      fontWeight:
                                                          Theme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          Theme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                                    color: Theme.of(
                                                            context)
                                                        .primaryText,
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        Theme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        Theme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                              elevation: 0.0,
                                              borderRadius:
                                                  BorderRadius.circular(14.0),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 1.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 40.0, 0.0, 40.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              FFButtonWidget(
                                                onPressed: () async {
                                                  if (costPageExpensesRecord
                                                          .category ==
                                                      'workFromHome') {
                                                    await widget!.expense!.update(
                                                        createExpensesRecordData(
                                                      expenseDate:
                                                          _model.datePicked,
                                                      wfhExpenseCost:
                                                          double.tryParse(_model
                                                              .costFieldTextController
                                                              .text),
                                                    ));
                                                  } else {
                                                    await widget!.expense!.update(
                                                        createExpensesRecordData(
                                                      cost: double.tryParse(_model
                                                          .costFieldTextController
                                                          .text),
                                                      expenseDate:
                                                          _model.datePicked,
                                                    ));
                                                  }

                                                  if (costPageExpensesRecord
                                                          .category ==
                                                      'meal') {
                                                    await widget!.expense!.update(
                                                        createExpensesRecordData(
                                                      restaurantName: _model
                                                          .nameFieldTextController
                                                          .text,
                                                    ));
                                                  } else if (costPageExpensesRecord
                                                          .category ==
                                                      'hotels') {
                                                    await widget!.expense!.update(
                                                        createExpensesRecordData(
                                                      hotelName: _model
                                                          .nameFieldTextController
                                                          .text,
                                                    ));
                                                  } else if ((costPageExpensesRecord
                                                              .category ==
                                                          'subscription') &&
                                                      valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.selfEmployed,
                                                          false)) {
                                                    await widget!.expense!.update(
                                                        createExpensesRecordData(
                                                      subscriptionName: _model
                                                          .nameFieldTextController
                                                          .text,
                                                    ));
                                                  }

                                                  if ((costPageExpensesRecord
                                                              .category ==
                                                          'meal') ||
                                                      (costPageExpensesRecord
                                                              .category ==
                                                          'travel') ||
                                                      (costPageExpensesRecord
                                                              .category ==
                                                          'hotels')) {
                                                    if (valueOrDefault<bool>(
                                                            currentUserDocument
                                                                ?.paye,
                                                            false) ==
                                                        true) {
                                                      context.pushNamed(
                                                        PAYEtravelTypePageWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'expense':
                                                              serializeParam(
                                                            widget!.expense,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    } else if (valueOrDefault<
                                                                bool>(
                                                            currentUserDocument
                                                                ?.selfEmployed,
                                                            false) ==
                                                        true) {
                                                      context.pushNamed(
                                                        SEtravelTypePageWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'expense':
                                                              serializeParam(
                                                            widget!.expense,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    }
                                                  } else if (costPageExpensesRecord
                                                          .category ==
                                                      'subscription') {
                                                    context.pushNamed(
                                                      ProfessionalBodiesPageWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'expense':
                                                            serializeParam(
                                                          widget!.expense,
                                                          ParamType
                                                              .DocumentReference,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  } else if (costPageExpensesRecord
                                                          .category ==
                                                      'equipment') {
                                                    if (valueOrDefault<bool>(
                                                            currentUserDocument
                                                                ?.paye,
                                                            false) ==
                                                        true) {
                                                      context.pushNamed(
                                                        NotSuppliedPageWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'expense':
                                                              serializeParam(
                                                            widget!.expense,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    } else {
                                                      context.pushNamed(
                                                        DualUsePageWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'expense':
                                                              serializeParam(
                                                            widget!.expense,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    }
                                                  } else if (costPageExpensesRecord
                                                          .category ==
                                                      'clothing') {
                                                    if (valueOrDefault<bool>(
                                                            currentUserDocument
                                                                ?.paye,
                                                            false) ==
                                                        true) {
                                                      context.pushNamed(
                                                        NotPPEPageWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'expense':
                                                              serializeParam(
                                                            widget!.expense,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    } else {
                                                      context.pushNamed(
                                                        NotEverydayPageWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'expense':
                                                              serializeParam(
                                                            widget!.expense,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    }
                                                  } else if (costPageExpensesRecord
                                                          .category ==
                                                      'insurance') {
                                                    context.pushNamed(
                                                      InsuranceTypePageWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'expense':
                                                            serializeParam(
                                                          widget!.expense,
                                                          ParamType
                                                              .DocumentReference,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  } else if (costPageExpensesRecord
                                                          .category ==
                                                      'education') {
                                                    context.pushNamed(
                                                      EducationRelevancyPageWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'expense':
                                                            serializeParam(
                                                          widget!.expense,
                                                          ParamType
                                                              .DocumentReference,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  } else if (costPageExpensesRecord
                                                          .category ==
                                                      'premises') {
                                                    context.pushNamed(
                                                      PremisesTypePageWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'expense':
                                                            serializeParam(
                                                          widget!.expense,
                                                          ParamType
                                                              .DocumentReference,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  } else if ((costPageExpensesRecord
                                                              .category ==
                                                          'workFromHome') &&
                                                      valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.selfEmployed,
                                                          false)) {
                                                    context.pushNamed(
                                                      OutOfPocketPageWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'expense':
                                                            serializeParam(
                                                          widget!.expense,
                                                          ParamType
                                                              .DocumentReference,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  } else {
                                                    context.pushNamed(
                                                      OutOfPocketPageWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'expense':
                                                            serializeParam(
                                                          widget!.expense,
                                                          ParamType
                                                              .DocumentReference,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  }
                                                },
                                                text: 'Confirm',
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 54.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: Theme.of(
                                                          context)
                                                      .primaryText,
                                                  textStyle:
                                                      Theme.of(
                                                              context)
                                                          .titleSmall
                                                          .override(
                                                            font: GoogleFonts
                                                                .openSans(
                                                              fontWeight:
                                                                  Theme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  Theme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                            ),
                                                            color: Colors.white,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                Theme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                Theme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          14.0),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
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
                      page: 'costPage',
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
