import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'premises_type_page_model.dart';
export 'premises_type_page_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class PremisesTypePageWidget extends StatefulWidget {
  const PremisesTypePageWidget({
    super.key,
    required this.expense,
  });

  final DocumentReference? expense;

  static String routeName = 'premisesTypePage';
  static String routePath = '/premisesTypePage';

  @override
  State<PremisesTypePageWidget> createState() => _PremisesTypePageWidgetState();
}

class _PremisesTypePageWidgetState extends State<PremisesTypePageWidget> {
  late PremisesTypePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PremisesTypePageModel());

    _model.otherFieldTextController ??= TextEditingController();
    _model.otherFieldFocusNode ??= FocusNode();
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
        body: Stack(
          children: [
            ListView(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 100.0),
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
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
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
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 20.0),
                                    child: Text(
                                      'What type of premises expense was this?',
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
                                            fontWeight:
                                                Theme.of(context)
                                                    .headlineSmall
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .headlineSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 20.0),
                                    child: Text(
                                      'Choose the option that best matches the cost you’re recording. HMRC allows you to claim a wide range of day-to-day business premises expenses, such as rent, rates, insurance, or repairs.',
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
                                            fontWeight:
                                                Theme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 20.0),
                                    child: DropDown<String>(
                                      controller: _model
                                              .insuranceTypeDropDownValueController ??=
                                          FormFieldController<String>(null),
                                      options: [
                                        'Rent',
                                        'Business rates',
                                        'Utilities (electricity, gas, water)',
                                        'Security',
                                        'Cleaning services',
                                        'Routine repairs & maintenance',
                                        'Waste disposal',
                                        'Service charges (e.g. landlord fees)',
                                        'Other'
                                      ],
                                      onChanged: (val) => safeSetState(() =>
                                          _model.insuranceTypeDropDownValue =
                                              val),
                                      height: 54.0,
                                      maxHeight: 300.0,
                                      searchHintTextStyle: Theme.of(
                                              context)
                                          .labelSmall
                                          .override(
                                            font: GoogleFonts.openSans(
                                              fontWeight:
                                                  Theme.of(context)
                                                      .labelSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                Theme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                      searchTextStyle: Theme.of(
                                              context)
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
                                            fontWeight:
                                                Theme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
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
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      hintText: 'Expense Type',
                                      searchHintText: 'Search',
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
                                      isSearchable: true,
                                      isMultiSelect: false,
                                    ),
                                  ),
                                  if (_model.insuranceTypeDropDownValue ==
                                      'Other')
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 20.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 54.0,
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(14.0),
                                        ),
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: TextFormField(
                                          controller:
                                              _model.otherFieldTextController,
                                          focusNode: _model.otherFieldFocusNode,
                                          autofocus: true,
                                          textCapitalization:
                                              TextCapitalization.words,
                                          textInputAction: TextInputAction.done,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: false,
                                            hintText: 'Please specify...',
                                            hintStyle:
                                                Theme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font:
                                                          GoogleFonts.openSans(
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
                                            enabledBorder: InputBorder.none,
                                            focusedBorder: InputBorder.none,
                                            errorBorder: InputBorder.none,
                                            focusedErrorBorder:
                                                InputBorder.none,
                                            contentPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    20.0, 0.0, 20.0, 0.0),
                                          ),
                                          style: Theme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.openSans(
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      Theme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    Theme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          cursorColor:
                                              Theme.of(context)
                                                  .primary,
                                          validator: _model
                                              .otherFieldTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            if (!isAndroid && !isiOS)
                                              TextInputFormatter.withFunction(
                                                  (oldValue, newValue) {
                                                return TextEditingValue(
                                                  selection: newValue.selection,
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
                                ],
                              ),
                              Align(
                                alignment: AlignmentDirectional(0.0, 1.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 20.0, 0.0, 40.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      FFButtonWidget(
                                        onPressed: () async {
                                          if (_model
                                                  .insuranceTypeDropDownValue ==
                                              'Other') {
                                            await widget!.expense!.update(
                                                createExpensesRecordData(
                                              premisesExpenseType: _model
                                                  .otherFieldTextController
                                                  .text,
                                            ));
                                          } else {
                                            await widget!.expense!.update(
                                                createExpensesRecordData(
                                              premisesExpenseType: _model
                                                  .insuranceTypeDropDownValue,
                                            ));
                                          }

                                          context.pushNamed(
                                            PremisesBusinessPageWidget
                                                .routeName,
                                            queryParameters: {
                                              'expense': serializeParam(
                                                widget!.expense,
                                                ParamType.DocumentReference,
                                              ),
                                            }.withoutNulls,
                                          );
                                        },
                                        text: 'Confirm',
                                        options: FFButtonOptions(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 54.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: Theme.of(context)
                                              .primaryText,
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
                                          borderRadius:
                                              BorderRadius.circular(14.0),
                                        ),
                                      ),
                                    ],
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
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: wrapWithModel(
                model: _model.navbarModel,
                updateCallback: () => safeSetState(() {}),
                child: NavbarWidget(
                  page: 'premisesTypePage',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
