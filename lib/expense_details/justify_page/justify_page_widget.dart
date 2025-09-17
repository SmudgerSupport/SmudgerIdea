import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'justify_page_model.dart';
export 'justify_page_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class JustifyPageWidget extends StatefulWidget {
  const JustifyPageWidget({
    super.key,
    required this.expense,
  });

  final DocumentReference? expense;

  static String routeName = 'justifyPage';
  static String routePath = '/justifyPage';

  @override
  State<JustifyPageWidget> createState() => _JustifyPageWidgetState();
}

class _JustifyPageWidgetState extends State<JustifyPageWidget> {
  late JustifyPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => JustifyPageModel());

    _model.titleFieldTextController ??= TextEditingController();
    _model.titleFieldFocusNode ??= FocusNode();

    _model.descriptionFieldFocusNode ??= FocusNode();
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

        final justifyPageExpensesRecord = snapshot.data!;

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
                            mainAxisAlignment: MainAxisAlignment.start,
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
                                  'Is there anything else about this expense that you\'d like to record?',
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
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 20.0),
                                child: Text(
                                  'Describing it in a few words can help to justify your expense to HMRC. It also allows you to search for this expense more easily in the future.',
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
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 20.0),
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height: 54.0,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .secondaryBackground,
                                    borderRadius: BorderRadius.circular(14.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: TextFormField(
                                    controller: _model.titleFieldTextController,
                                    focusNode: _model.titleFieldFocusNode,
                                    autofocus: true,
                                    textCapitalization:
                                        TextCapitalization.sentences,
                                    textInputAction: TextInputAction.done,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      isDense: false,
                                      hintText: 'Business travel mileage',
                                      hintStyle: Theme.of(context)
                                          .labelMedium
                                          .override(
                                            font: GoogleFonts.openSans(
                                              fontWeight:
                                                  Theme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                Theme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                      enabledBorder: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      errorBorder: InputBorder.none,
                                      focusedErrorBorder: InputBorder.none,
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
                                                Theme.of(context)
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
                                        Theme.of(context).primary,
                                    validator: _model
                                        .titleFieldTextControllerValidator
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
                                                        .sentences),
                                          );
                                        }),
                                    ],
                                  ),
                                ),
                              ),
                              if ((valueOrDefault<bool>(
                                          currentUserDocument?.paye, false) ==
                                      true) &&
                                  (valueOrDefault<bool>(
                                          currentUserDocument?.selfEmployed,
                                          false) ==
                                      true))
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: AuthUserStreamWidget(
                                    builder: (context) => Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(14.0),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: TextFormField(
                                        controller: _model
                                                .descriptionFieldTextController ??=
                                            TextEditingController(
                                          text: () {
                                            if (justifyPageExpensesRecord.category ==
                                                'meal') {
                                              return 'This meal at ${justifyPageExpensesRecord.restaurantName} was wholly and necessarily incurred on ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)} whilst traveling ${() {
                                                if (justifyPageExpensesRecord
                                                        .journeyType ==
                                                    'Between Workplaces') {
                                                  return 'between workplaces';
                                                } else if (justifyPageExpensesRecord
                                                        .journeyType ==
                                                    'Work to Home / Home to Work') {
                                                  return 'between my home and a workplace';
                                                } else {
                                                  return justifyPageExpensesRecord
                                                      .journeyType;
                                                }
                                              }()} as part of my duties ${() {
                                                if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Permanent') {
                                                  return 'at my permanent workplace';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Work from Home') {
                                                  return ' whilst working from home';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Temporary') {
                                                  return 'at my temporary workplace';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Itinerant') {
                                                  return 'as an itinerant worker with no permanent workplace';
                                                } else {
                                                  return justifyPageExpensesRecord
                                                      .workplaceType;
                                                }
                                              }()}. The meal was not consumed at or near my home. It was not part of a social, recreational, or personal event. The cost of the meal was ${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}, which I paid personally, and the purpose of the expense was to sustain me while performing my job duties away from my usual workplace. All details have been recorded to comply with HMRC requirements for tax-deductible travel and subsistence expenses.';
                                            } else if (justifyPageExpensesRecord.category ==
                                                'hotels') {
                                              return 'This overnight stay at ${justifyPageExpensesRecord.hotelName} was wholly and necessarily incurred on ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)} as part of a business trip, whilst traveling ${() {
                                                if (justifyPageExpensesRecord
                                                        .journeyType ==
                                                    'Between Workplaces') {
                                                  return 'between workplaces';
                                                } else if (justifyPageExpensesRecord
                                                        .journeyType ==
                                                    'Work to Home / Home to Work') {
                                                  return 'between my home and a workplace';
                                                } else {
                                                  return justifyPageExpensesRecord
                                                      .journeyType;
                                                }
                                              }()} as part of my duties ${() {
                                                if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Permanent') {
                                                  return 'at my permanent workplace';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Work from Home') {
                                                  return ' whilst working from home';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Temporary') {
                                                  return 'at my temporary workplace';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Itinerant') {
                                                  return 'as an itinerant worker with no permanent workplace';
                                                } else {
                                                  return justifyPageExpensesRecord
                                                      .workplaceType;
                                                }
                                              }()}. This journey required me to be away from home. The stay was directly connected to my duties and not for personal or recreational purposes. The cost of the hotel was ${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}, paid by me, with receipts retained. This was necessary as I could not reasonably return home the same day.';
                                            } else if ((justifyPageExpensesRecord.category == 'travel') &&
                                                ((justifyPageExpensesRecord.vehicleJourney == 'Own Car/Van') ||
                                                    (justifyPageExpensesRecord.vehicleJourney ==
                                                        'Own Motorbike') ||
                                                    (justifyPageExpensesRecord.vehicleJourney ==
                                                        'Own Bicycle'))) {
                                              return 'This journey took place on ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)}, starting at ${justifyPageExpensesRecord.postcodeStart} and ending at ${justifyPageExpensesRecord.postcodeEnd}, covering ${justifyPageExpensesRecord.miles.toString()} miles in total. The journey was ${() {
                                                if (justifyPageExpensesRecord
                                                        .journeyType ==
                                                    'Between Workplaces') {
                                                  return 'between workplaces';
                                                } else if (justifyPageExpensesRecord
                                                        .journeyType ==
                                                    'Work to Home / Home to Work') {
                                                  return 'between my home and a workplace';
                                                } else {
                                                  return justifyPageExpensesRecord
                                                      .journeyType;
                                                }
                                              }()} as part of my duties ${() {
                                                if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Permanent') {
                                                  return 'at my permanent workplace';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Work from Home') {
                                                  return ' whilst working from home';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Temporary') {
                                                  return 'at my temporary workplace';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Itinerant') {
                                                  return 'as an itinerant worker with no permanent workplace';
                                                } else {
                                                  return justifyPageExpensesRecord
                                                      .workplaceType;
                                                }
                                              }()}. The mileage is claimed at the HMRC approved rate per mile.${(valueOrDefault(currentUserDocument?.totalCarMiles, 0) >= 0) && (justifyPageExpensesRecord.vehicleJourney == 'Own Car/Van') ? ' Prior to this journey, I had driven ${valueOrDefault(currentUserDocument?.totalCarMiles, 0).toString()} miles in my own car this tax year. ' : ' '}This journey was wholly for business purposes and not part of my normal commute.';
                                            } else if ((justifyPageExpensesRecord.category == 'travel') &&
                                                !((justifyPageExpensesRecord.vehicleJourney ==
                                                        'Own Car/Van') ||
                                                    (justifyPageExpensesRecord
                                                            .vehicleJourney ==
                                                        'Own Motorbike') ||
                                                    (justifyPageExpensesRecord
                                                            .vehicleJourney ==
                                                        'Own Bicycle'))) {
                                              return 'The cost of these tickets was wholly and necessarily incurred on ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)} as part of a business journey, whilst traveling ${() {
                                                if (justifyPageExpensesRecord
                                                        .journeyType ==
                                                    'Between Workplaces') {
                                                  return 'between workplaces';
                                                } else if (justifyPageExpensesRecord
                                                        .journeyType ==
                                                    'Work to Home / Home to Work') {
                                                  return 'between my home and a workplace';
                                                } else {
                                                  return justifyPageExpensesRecord
                                                      .journeyType;
                                                }
                                              }()} as part of my duties ${() {
                                                if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Permanent') {
                                                  return 'at my permanent workplace';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Work from Home') {
                                                  return ' whilst working from home';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Temporary') {
                                                  return 'at my temporary workplace';
                                                } else if (justifyPageExpensesRecord
                                                        .workplaceType ==
                                                    'Itinerant') {
                                                  return 'as an itinerant worker with no permanent workplace';
                                                } else {
                                                  return justifyPageExpensesRecord
                                                      .workplaceType;
                                                }
                                              }()}. The cost of the journey was ${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}, paid by me, with receipts retained. This journey was wholly for business purposes and not part of my normal commute.';
                                            } else if ((justifyPageExpensesRecord.category ==
                                                    'workFromHome') &&
                                                (justifyPageExpensesRecord.wfhExpenseType ==
                                                    'Broadband & telephone')) {
                                              return 'The total cost of this bill for the period beginning ${dateTimeFormat("d/M/y", justifyPageExpensesRecord.wfhStartDate)} to ${dateTimeFormat("d/M/y", justifyPageExpensesRecord.wfhEndDate)} was ${formatNumber(
                                                justifyPageExpensesRecord
                                                    .wfhExpenseCost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}. Based on usage records and reasonable estimates, ${justifyPageExpensesRecord.wfhPercentUsage.toString()}% of this service relates directly to business purposes. In line with HMRC guidance, I have excluded all private use and restricted the deduction to the business proportion only.';
                                            } else if ((justifyPageExpensesRecord.category ==
                                                    'workFromHome') &&
                                                (justifyPageExpensesRecord.wfhExpenseType !=
                                                    'Broadband & telephone') &&
                                                (justifyPageExpensesRecord
                                                        .wfhFixedOrVariable ==
                                                    'variable')) {
                                              return 'The total cost of this bill for ${justifyPageExpensesRecord.wfhExpenseType} for the period beginning ${dateTimeFormat("d/M/y", justifyPageExpensesRecord.wfhStartDate)} to ${dateTimeFormat("d/M/y", justifyPageExpensesRecord.wfhEndDate)} was ${formatNumber(
                                                justifyPageExpensesRecord
                                                    .wfhExpenseCost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}. My property contains ${justifyPageExpensesRecord.wfhTotalRooms.toString()} usable rooms, of which ${justifyPageExpensesRecord.wfhBusinessRooms.toString()}${justifyPageExpensesRecord.wfhBusinessRooms == 1 ? ' is used for business purposes. This room is' : ' are used for business purposes. These rooms are'} used for work on average ${justifyPageExpensesRecord.wfhPercentUsage.toString()}% of the time. In line with HMRC guidance on reasonable apportionment, I have restricted the deduction to reflect both the proportion of the property used and the time it is used for business purposes.';
                                            } else if ((justifyPageExpensesRecord.category ==
                                                    'workFromHome') &&
                                                (justifyPageExpensesRecord.wfhExpenseType !=
                                                    'Broadband & telephone') &&
                                                (justifyPageExpensesRecord.wfhFixedOrVariable ==
                                                    'fixed')) {
                                              return 'The total cost of this bill for ${justifyPageExpensesRecord.wfhExpenseType} for the period beginning ${dateTimeFormat("d/M/y", justifyPageExpensesRecord.wfhStartDate)} to ${dateTimeFormat("d/M/y", justifyPageExpensesRecord.wfhEndDate)} was ${formatNumber(
                                                justifyPageExpensesRecord
                                                    .wfhExpenseCost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}. My property contains ${justifyPageExpensesRecord.wfhTotalRooms.toString()} usable rooms, of which ${justifyPageExpensesRecord.wfhBusinessRooms.toString()}${justifyPageExpensesRecord.wfhBusinessRooms == 1 ? ' is' : ' are'} used for business purposes. As this is a fixed household cost that does not vary with time spent in the property, I have apportioned it on a room basis only. This approach accords with HMRC’s principle of a fair and reasonable allocation.';
                                            } else if (justifyPageExpensesRecord.category ==
                                                'subscription') {
                                              return 'This subscription is to ${justifyPageExpensesRecord.subscriptionName}${valueOrDefault<bool>(currentUserDocument?.paye, false) ? ', which is included in HMRC’s approved list of deductible professional bodies. The cost was ' : '. The cost was '}${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}, paid personally on ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)}. This membership is wholly and exclusively necessary for my job role and is not for personal use.';
                                            } else if (justifyPageExpensesRecord.category ==
                                                'equipment') {
                                              return 'On ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)}, I purchased this for ${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}. This equipment is used wholly and exclusively for my job role. It is not used for personal purposes. The proof of purchase is retained as evidence.';
                                            } else if (justifyPageExpensesRecord.category ==
                                                'clothing') {
                                              return 'On ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)}, I purchased this for ${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}. This clothing is used wholly and exclusively for my job role and is not suitable for everyday wear. The proof of purchase is retained as evidence.';
                                            } else if (justifyPageExpensesRecord.category ==
                                                'insurance') {
                                              return 'On ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)}, I purchased this ${justifyPageExpensesRecord.insuranceType} cover at a cost of ${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}. This policy directly protects my business and is necessary to manage risks associated with my trade. ${() {
                                                if (justifyPageExpensesRecord
                                                        .insuranceUse ==
                                                    'Business use') {
                                                  return 'The policy does not cover personal risks. ';
                                                } else if (justifyPageExpensesRecord
                                                        .insuranceUse ==
                                                    'Mixed use') {
                                                  return 'This policy covers both personal and business use, and the business element has been calculated at ${justifyPageExpensesRecord.insurancePercent.toString()}% of the total cost, based on a fair and reasonable apportionment method. ';
                                                } else {
                                                  return '';
                                                }
                                              }()}Documentation and policy schedule are retained.';
                                            } else if (justifyPageExpensesRecord.category ==
                                                'premises') {
                                              return 'On ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)}, I incurred this cost for ${justifyPageExpensesRecord.premisesExpenseType} at my business premises, at a cost of ${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}. These premises are used wholly and exclusively for the purpose of my trade and this was a vital ongoing expense, not an improvement or enhancement of the property. The proof of purchase is retained as evidence.';
                                            } else if (justifyPageExpensesRecord.category ==
                                                'education') {
                                              return 'On ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)}, I enrolled in this ${justifyPageExpensesRecord.educationName != null && justifyPageExpensesRecord.educationName != '' ? '\"${justifyPageExpensesRecord.educationName}\"' : ''} ${justifyPageExpensesRecord.educationType == 'Other' ? 'education' : justifyPageExpensesRecord.educationType} for a cost of ${formatNumber(
                                                justifyPageExpensesRecord.cost,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )}. The course directly updates and maintains skills necessary for my existing trade, ensuring I can continue to provide services to clients. This is not for personal development or acquiring a new trade. Invoice and certificate of attendance are retained.';
                                            } else if ((justifyPageExpensesRecord.category ==
                                                    'workFromHome') &&
                                                (valueOrDefault<bool>(currentUserDocument?.paye, false) == true)) {
                                              return 'I am claiming the HMRC flat rate allowance for working from home, as my employer required me to carry out my duties from home for ${justifyPageExpensesRecord.wfhWeeks.toString()} weeks. This was mandated by my employer and was not a personal choice. During this period I incurred additional household costs that I would not otherwise have had, and my claim follows HMRC’s approved flat rate method rather than individual itemisation of bills.';
                                            } else {
                                              return (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.selfEmployed,
                                                          false) ==
                                                      true
                                                  ? 'This expense was incurred on ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)} at a cost of ${formatNumber(
                                                      justifyPageExpensesRecord
                                                          .cost,
                                                      formatType:
                                                          FormatType.decimal,
                                                      decimalType: DecimalType
                                                          .periodDecimal,
                                                      currency: '£',
                                                    )} in the ordinary course of running my business. It was wholly and exclusively for business purposes, directly supporting my ability to carry out trade activities, and is not a private or personal cost. Evidence of payment is retained.'
                                                  : 'This expense was incurred on ${justifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", justifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", justifyPageExpensesRecord.createdAt)} at a cost of ${formatNumber(
                                                      justifyPageExpensesRecord
                                                          .cost,
                                                      formatType:
                                                          FormatType.decimal,
                                                      decimalType: DecimalType
                                                          .periodDecimal,
                                                      currency: '£',
                                                    )} and was necessary for me to perform my duties as an employee in my role. It was not reimbursed by my employer, is not a personal or social cost, and is directly connected to my employment. Supporting evidence has been retained.');
                                            }
                                          }(),
                                        ),
                                        focusNode:
                                            _model.descriptionFieldFocusNode,
                                        autofocus: true,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                        textInputAction: TextInputAction.done,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: false,
                                          hintStyle: Theme.of(
                                                  context)
                                              .labelMedium
                                              .override(
                                                font: GoogleFonts.openSans(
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
                                                    Theme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    Theme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          enabledBorder: InputBorder.none,
                                          focusedBorder: InputBorder.none,
                                          errorBorder: InputBorder.none,
                                          focusedErrorBorder: InputBorder.none,
                                          contentPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  20.0, 20.0, 20.0, 20.0),
                                        ),
                                        style: Theme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.openSans(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    Theme.of(context)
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
                                        maxLines: 5,
                                        cursorColor:
                                            Theme.of(context)
                                                .primary,
                                        validator: _model
                                            .descriptionFieldTextControllerValidator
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
                                                            .sentences),
                                              );
                                            }),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 20.0, 0.0, 40.0),
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    await widget!.expense!
                                        .update(createExpensesRecordData(
                                      userTitle:
                                          _model.titleFieldTextController.text,
                                      initialCost:
                                          justifyPageExpensesRecord.cost,
                                    ));
                                    _model.costPageState =
                                        justifyPageExpensesRecord.cost;
                                    safeSetState(() {});
                                    if (justifyPageExpensesRecord.category ==
                                        'meal') {
                                      if (justifyPageExpensesRecord
                                              .journeyType ==
                                          'Work to Home / Home to Work') {
                                        if (justifyPageExpensesRecord
                                                .workplaceType !=
                                            'Temporary') {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            deductible: false,
                                          ));

                                          context.pushNamed(
                                            NonDeductiblePageWidget.routeName,
                                            queryParameters: {
                                              'expense': serializeParam(
                                                widget!.expense,
                                                ParamType.DocumentReference,
                                              ),
                                            }.withoutNulls,
                                          );

                                          return;
                                        } else if ((justifyPageExpensesRecord
                                                    .workplaceType ==
                                                'workFromHome') &&
                                            valueOrDefault<bool>(
                                                currentUserDocument?.mandateWfh,
                                                false)) {
                                        } else if (justifyPageExpensesRecord
                                                .workplaceType ==
                                            'Itinerant') {}
                                      } else if (justifyPageExpensesRecord
                                              .journeyType ==
                                          'Between Workplaces') {
                                      } else {
                                        await justifyPageExpensesRecord
                                            .reference
                                            .update(createExpensesRecordData(
                                          deductible: false,
                                        ));

                                        context.pushNamed(
                                          NonDeductiblePageWidget.routeName,
                                          queryParameters: {
                                            'expense': serializeParam(
                                              widget!.expense,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }

                                      if (!(justifyPageExpensesRecord
                                              .notNearHome &&
                                          justifyPageExpensesRecord
                                              .reasonableCost &&
                                          justifyPageExpensesRecord
                                              .notSocialEntertainment)) {
                                        await justifyPageExpensesRecord
                                            .reference
                                            .update(createExpensesRecordData(
                                          deductible: false,
                                        ));

                                        context.pushNamed(
                                          NonDeductiblePageWidget.routeName,
                                          queryParameters: {
                                            'expense': serializeParam(
                                              widget!.expense,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }
                                    } else if ((justifyPageExpensesRecord
                                                .category ==
                                            'travel') ||
                                        (justifyPageExpensesRecord.category ==
                                            'hotels')) {
                                      if (justifyPageExpensesRecord
                                              .journeyType ==
                                          'Work to Home / Home to Work') {
                                        if (justifyPageExpensesRecord
                                                .workplaceType !=
                                            'Temporary') {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            deductible: false,
                                          ));

                                          context.pushNamed(
                                            NonDeductiblePageWidget.routeName,
                                            queryParameters: {
                                              'expense': serializeParam(
                                                widget!.expense,
                                                ParamType.DocumentReference,
                                              ),
                                            }.withoutNulls,
                                          );

                                          return;
                                        } else if ((justifyPageExpensesRecord
                                                    .workplaceType ==
                                                'workFromHome') &&
                                            valueOrDefault<bool>(
                                                currentUserDocument?.mandateWfh,
                                                false)) {
                                        } else if (justifyPageExpensesRecord
                                                .workplaceType ==
                                            'Itinerant') {}
                                      } else if (justifyPageExpensesRecord
                                              .journeyType ==
                                          'Between Workplaces') {
                                      } else {
                                        await justifyPageExpensesRecord
                                            .reference
                                            .update(createExpensesRecordData(
                                          deductible: false,
                                        ));

                                        context.pushNamed(
                                          NonDeductiblePageWidget.routeName,
                                          queryParameters: {
                                            'expense': serializeParam(
                                              widget!.expense,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }
                                    } else if (justifyPageExpensesRecord
                                            .category ==
                                        'subscription') {
                                      if (!justifyPageExpensesRecord
                                          .approvedSubscription) {
                                        await justifyPageExpensesRecord
                                            .reference
                                            .update(createExpensesRecordData(
                                          deductible: false,
                                        ));

                                        context.pushNamed(
                                          NonDeductiblePageWidget.routeName,
                                          queryParameters: {
                                            'expense': serializeParam(
                                              widget!.expense,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }
                                    } else if (justifyPageExpensesRecord
                                            .category ==
                                        'equipment') {
                                      if (valueOrDefault<bool>(
                                              currentUserDocument?.paye,
                                              false) ==
                                          true) {
                                        if (!(justifyPageExpensesRecord
                                                .notSupplied &&
                                            justifyPageExpensesRecord
                                                .notVehicle &&
                                            justifyPageExpensesRecord.notPPE &&
                                            justifyPageExpensesRecord
                                                .notClothing)) {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            deductible: false,
                                          ));
                                          if ((justifyPageExpensesRecord
                                                      .dualUsage ==
                                                  true) &&
                                              (justifyPageExpensesRecord
                                                      .dualPercentage !=
                                                  null)) {
                                            await widget!.expense!.update(
                                                createExpensesRecordData(
                                              cost: justifyPageExpensesRecord
                                                      .cost *
                                                  (justifyPageExpensesRecord
                                                          .dualPercentage /
                                                      100),
                                            ));
                                          }

                                          context.pushNamed(
                                            NonDeductiblePageWidget.routeName,
                                            queryParameters: {
                                              'expense': serializeParam(
                                                widget!.expense,
                                                ParamType.DocumentReference,
                                              ),
                                            }.withoutNulls,
                                          );

                                          return;
                                        }
                                      }
                                    } else if (justifyPageExpensesRecord
                                            .category ==
                                        'clothing') {
                                      if (valueOrDefault<bool>(
                                              currentUserDocument?.paye,
                                              false) ==
                                          true) {
                                        if (!(justifyPageExpensesRecord
                                                .notPPE &&
                                            justifyPageExpensesRecord
                                                .noFreeService &&
                                            justifyPageExpensesRecord
                                                .notEverydayUse &&
                                            justifyPageExpensesRecord
                                                .cleaningRepairTailoring)) {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            deductible: false,
                                          ));

                                          context.pushNamed(
                                            NonDeductiblePageWidget.routeName,
                                            queryParameters: {
                                              'expense': serializeParam(
                                                widget!.expense,
                                                ParamType.DocumentReference,
                                              ),
                                            }.withoutNulls,
                                          );

                                          return;
                                        }
                                      } else {
                                        if (justifyPageExpensesRecord
                                                .notEverydayUse !=
                                            true) {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            deductible: false,
                                          ));

                                          context.pushNamed(
                                            NonDeductiblePageWidget.routeName,
                                            queryParameters: {
                                              'expense': serializeParam(
                                                widget!.expense,
                                                ParamType.DocumentReference,
                                              ),
                                            }.withoutNulls,
                                          );

                                          return;
                                        }
                                      }
                                    } else if (justifyPageExpensesRecord
                                            .category ==
                                        'workFromHome') {
                                      if (valueOrDefault<bool>(
                                              currentUserDocument?.paye,
                                              false) ==
                                          true) {
                                        if (!(justifyPageExpensesRecord
                                                .wfhMandate &&
                                            (justifyPageExpensesRecord
                                                        .wfhEvidence !=
                                                    null &&
                                                justifyPageExpensesRecord
                                                        .wfhEvidence !=
                                                    ''))) {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            deductible: false,
                                          ));

                                          context.pushNamed(
                                            NonDeductiblePageWidget.routeName,
                                            queryParameters: {
                                              'expense': serializeParam(
                                                widget!.expense,
                                                ParamType.DocumentReference,
                                              ),
                                            }.withoutNulls,
                                          );

                                          return;
                                        }
                                      }
                                    } else if (justifyPageExpensesRecord
                                            .category ==
                                        'health') {
                                      if (valueOrDefault<bool>(
                                              currentUserDocument?.paye,
                                              false) ==
                                          true) {
                                        await justifyPageExpensesRecord
                                            .reference
                                            .update(createExpensesRecordData(
                                          deductible: false,
                                        ));

                                        context.pushNamed(
                                          NonDeductiblePageWidget.routeName,
                                          queryParameters: {
                                            'expense': serializeParam(
                                              widget!.expense,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }
                                    } else if (justifyPageExpensesRecord
                                            .category ==
                                        'education') {
                                      if (justifyPageExpensesRecord
                                              .educationRelevancy !=
                                          true) {
                                        await justifyPageExpensesRecord
                                            .reference
                                            .update(createExpensesRecordData(
                                          deductible: false,
                                        ));

                                        context.pushNamed(
                                          NonDeductiblePageWidget.routeName,
                                          queryParameters: {
                                            'expense': serializeParam(
                                              widget!.expense,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }
                                    } else if (justifyPageExpensesRecord
                                            .category ==
                                        'premises') {
                                      if (!((justifyPageExpensesRecord
                                                  .premisesSolelyForBusiness ==
                                              true) &&
                                          (justifyPageExpensesRecord
                                                  .premisesVitalExpense ==
                                              true))) {
                                        await justifyPageExpensesRecord
                                            .reference
                                            .update(createExpensesRecordData(
                                          deductible: false,
                                        ));

                                        context.pushNamed(
                                          NonDeductiblePageWidget.routeName,
                                          queryParameters: {
                                            'expense': serializeParam(
                                              widget!.expense,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }
                                    }

                                    if (justifyPageExpensesRecord
                                            .whollyExclusively &&
                                        justifyPageExpensesRecord.outPocket) {
                                      await justifyPageExpensesRecord.reference
                                          .update(createExpensesRecordData(
                                        deductible: true,
                                      ));
                                      if ((justifyPageExpensesRecord.category ==
                                              'travel') &&
                                          ((justifyPageExpensesRecord.vehicleJourney ==
                                                  'Own Car/Van') ||
                                              (justifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Own Motorbike') ||
                                              (justifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Own Bicycle'))) {
                                        if ((justifyPageExpensesRecord
                                                    .vehicleJourney ==
                                                'Own Car/Van') &&
                                            (justifyPageExpensesRecord.miles !=
                                                null)) {
                                          if (valueOrDefault(
                                                  currentUserDocument
                                                      ?.totalCarMiles,
                                                  0) <=
                                              10000) {
                                            await justifyPageExpensesRecord
                                                .reference
                                                .update(
                                                    createExpensesRecordData(
                                              cost: ((justifyPageExpensesRecord
                                                              .miles ??
                                                          0) *
                                                      0.45)
                                                  .toDouble(),
                                            ));
                                            _model.costPageState =
                                                ((justifyPageExpensesRecord
                                                                .miles ??
                                                            0) *
                                                        0.45)
                                                    .toDouble();
                                            safeSetState(() {});
                                          } else {
                                            await justifyPageExpensesRecord
                                                .reference
                                                .update(
                                                    createExpensesRecordData(
                                              cost: ((justifyPageExpensesRecord
                                                              .miles ??
                                                          0) *
                                                      0.25)
                                                  .toDouble(),
                                            ));
                                            _model.costPageState =
                                                ((justifyPageExpensesRecord
                                                                .miles ??
                                                            0) *
                                                        0.25)
                                                    .toDouble();
                                            safeSetState(() {});
                                          }

                                          await currentUserReference!.update({
                                            ...mapToFirestore(
                                              {
                                                'total_car_miles':
                                                    FieldValue.increment(
                                                        justifyPageExpensesRecord
                                                            .miles),
                                              },
                                            ),
                                          });
                                          if (justifyPageExpensesRecord
                                                  .travelReimbursement >
                                              0.0) {
                                            await widget!.expense!.update({
                                              ...mapToFirestore(
                                                {
                                                  'cost': FieldValue.increment(
                                                      -(justifyPageExpensesRecord
                                                          .travelReimbursement)),
                                                },
                                              ),
                                            });
                                            _model.costPageState =
                                                _model.costPageState! +
                                                    (-justifyPageExpensesRecord
                                                        .travelReimbursement
                                                        .abs());
                                            safeSetState(() {});
                                            if (_model.costPageState! < 0.0) {
                                              await widget!.expense!.update(
                                                  createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                              _model.costPageState = 0.0;
                                              safeSetState(() {});
                                            }
                                          }
                                          if (justifyPageExpensesRecord
                                                  .journeyType ==
                                              'Work to Home / Home to Work') {
                                            if ((valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementHomeTravel,
                                                        false) ==
                                                    true) &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) >
                                                    _model.costPageState!)) {
                                              if (valueOrDefault(
                                                      currentUserDocument
                                                          ?.totalCarMiles,
                                                      0) <=
                                                  10000) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'MonthlyReimbursementRemaining':
                                                          FieldValue.increment(
                                                              -(((justifyPageExpensesRecord
                                                                              .miles ??
                                                                          0) *
                                                                      0.45)
                                                                  .toDouble())),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'MonthlyReimbursementRemaining':
                                                          FieldValue.increment(
                                                              -(((justifyPageExpensesRecord
                                                                              .miles ??
                                                                          0) *
                                                                      0.25)
                                                                  .toDouble())),
                                                    },
                                                  ),
                                                });
                                              }

                                              await justifyPageExpensesRecord
                                                  .reference
                                                  .update(
                                                      createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                            } else {
                                              if ((valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) >
                                                      0.0) &&
                                                  (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementHomeTravel,
                                                          false) ==
                                                      true) &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) <
                                                      _model.costPageState!)) {
                                                _model.costPageState = _model
                                                        .costPageState! +
                                                    (-valueOrDefault(
                                                            currentUserDocument
                                                                ?.monthlyReimbursementRemaining,
                                                            0.0)
                                                        .abs());
                                                safeSetState(() {});

                                                await widget!.expense!.update(
                                                    createExpensesRecordData(
                                                  cost: _model.costPageState,
                                                ));

                                                await currentUserReference!
                                                    .update(
                                                        createUsersRecordData(
                                                  monthlyReimbursementRemaining:
                                                      0.0,
                                                ));
                                              }
                                            }
                                          } else {
                                            if ((valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementWorkplaceTravel,
                                                        false) ==
                                                    true) &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) >
                                                    _model.costPageState!)) {
                                              if (valueOrDefault(
                                                      currentUserDocument
                                                          ?.totalCarMiles,
                                                      0) <=
                                                  10000) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'MonthlyReimbursementRemaining':
                                                          FieldValue.increment(
                                                              -(((justifyPageExpensesRecord
                                                                              .miles ??
                                                                          0) *
                                                                      0.45)
                                                                  .toDouble())),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'MonthlyReimbursementRemaining':
                                                          FieldValue.increment(
                                                              -(((justifyPageExpensesRecord
                                                                              .miles ??
                                                                          0) *
                                                                      0.25)
                                                                  .toDouble())),
                                                    },
                                                  ),
                                                });
                                              }

                                              await justifyPageExpensesRecord
                                                  .reference
                                                  .update(
                                                      createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                            } else {
                                              if ((valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) >
                                                      0.0) &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) <
                                                      _model.costPageState!) &&
                                                  (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementWorkplaceTravel,
                                                          false) ==
                                                      true)) {
                                                _model.costPageState = _model
                                                        .costPageState! +
                                                    (-valueOrDefault(
                                                            currentUserDocument
                                                                ?.monthlyReimbursementRemaining,
                                                            0.0)
                                                        .abs());
                                                safeSetState(() {});

                                                await widget!.expense!.update(
                                                    createExpensesRecordData(
                                                  cost: _model.costPageState,
                                                ));

                                                await currentUserReference!
                                                    .update(
                                                        createUsersRecordData(
                                                  monthlyReimbursementRemaining:
                                                      0.0,
                                                ));
                                              }
                                            }
                                          }
                                        } else if (justifyPageExpensesRecord
                                                .vehicleJourney ==
                                            'Own Motorbike') {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            cost: ((justifyPageExpensesRecord
                                                            .miles ??
                                                        0) *
                                                    0.24)
                                                .toDouble(),
                                          ));
                                          _model.costPageState =
                                              ((justifyPageExpensesRecord
                                                              .miles ??
                                                          0) *
                                                      0.24)
                                                  .toDouble();
                                          safeSetState(() {});
                                          if (justifyPageExpensesRecord
                                                  .travelReimbursement >
                                              0.0) {
                                            await widget!.expense!.update({
                                              ...mapToFirestore(
                                                {
                                                  'cost': FieldValue.increment(
                                                      -(justifyPageExpensesRecord
                                                          .travelReimbursement)),
                                                },
                                              ),
                                            });
                                            _model.costPageState =
                                                _model.costPageState! +
                                                    (-justifyPageExpensesRecord
                                                        .travelReimbursement
                                                        .abs());
                                            safeSetState(() {});
                                            if (_model.costPageState! < 0.0) {
                                              await widget!.expense!.update(
                                                  createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                              _model.costPageState = 0.0;
                                              safeSetState(() {});
                                            }
                                          }
                                          if (justifyPageExpensesRecord
                                                  .journeyType ==
                                              'Work to Home / Home to Work') {
                                            if ((valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementHomeTravel,
                                                        false) ==
                                                    true) &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) >
                                                    _model.costPageState!)) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'MonthlyReimbursementRemaining':
                                                        FieldValue.increment(
                                                            -(((justifyPageExpensesRecord
                                                                            .miles ??
                                                                        0) *
                                                                    0.24)
                                                                .toDouble())),
                                                  },
                                                ),
                                              });

                                              await justifyPageExpensesRecord
                                                  .reference
                                                  .update(
                                                      createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                            } else {
                                              if ((valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) >
                                                      0.0) &&
                                                  (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementHomeTravel,
                                                          false) ==
                                                      true) &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) <
                                                      _model.costPageState!)) {
                                                _model.costPageState = _model
                                                        .costPageState! +
                                                    (-valueOrDefault(
                                                            currentUserDocument
                                                                ?.monthlyReimbursementRemaining,
                                                            0.0)
                                                        .abs());
                                                safeSetState(() {});

                                                await widget!.expense!.update(
                                                    createExpensesRecordData(
                                                  cost: _model.costPageState,
                                                ));

                                                await currentUserReference!
                                                    .update(
                                                        createUsersRecordData(
                                                  monthlyReimbursementRemaining:
                                                      0.0,
                                                ));
                                              }
                                            }
                                          } else {
                                            if ((valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementWorkplaceTravel,
                                                        false) ==
                                                    true) &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) >
                                                    _model.costPageState!)) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'MonthlyReimbursementRemaining':
                                                        FieldValue.increment(
                                                            -(((justifyPageExpensesRecord
                                                                            .miles ??
                                                                        0) *
                                                                    0.24)
                                                                .toDouble())),
                                                  },
                                                ),
                                              });

                                              await justifyPageExpensesRecord
                                                  .reference
                                                  .update(
                                                      createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                            } else {
                                              if ((valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) >
                                                      0.0) &&
                                                  (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementWorkplaceTravel,
                                                          false) ==
                                                      true) &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) <
                                                      _model.costPageState!)) {
                                                _model.costPageState = _model
                                                        .costPageState! +
                                                    (-valueOrDefault(
                                                            currentUserDocument
                                                                ?.monthlyReimbursementRemaining,
                                                            0.0)
                                                        .abs());
                                                safeSetState(() {});

                                                await widget!.expense!.update(
                                                    createExpensesRecordData(
                                                  cost: _model.costPageState,
                                                ));

                                                await currentUserReference!
                                                    .update(
                                                        createUsersRecordData(
                                                  monthlyReimbursementRemaining:
                                                      0.0,
                                                ));
                                              }
                                            }
                                          }
                                        } else if (justifyPageExpensesRecord
                                                .vehicleJourney ==
                                            'Own Bicycle') {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            cost: ((justifyPageExpensesRecord
                                                            .miles ??
                                                        0) *
                                                    0.20)
                                                .toDouble(),
                                          ));
                                          _model.costPageState =
                                              ((justifyPageExpensesRecord
                                                              .miles ??
                                                          0) *
                                                      0.20)
                                                  .toDouble();
                                          safeSetState(() {});
                                          if (justifyPageExpensesRecord
                                                  .travelReimbursement >
                                              0.0) {
                                            await widget!.expense!.update({
                                              ...mapToFirestore(
                                                {
                                                  'cost': FieldValue.increment(
                                                      -(justifyPageExpensesRecord
                                                          .travelReimbursement)),
                                                },
                                              ),
                                            });
                                            _model.costPageState =
                                                _model.costPageState! +
                                                    (-justifyPageExpensesRecord
                                                        .travelReimbursement
                                                        .abs());
                                            safeSetState(() {});
                                            if (_model.costPageState! < 0.0) {
                                              await widget!.expense!.update(
                                                  createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                              _model.costPageState = 0.0;
                                              safeSetState(() {});
                                            }
                                          }
                                          if (justifyPageExpensesRecord
                                                  .journeyType ==
                                              'Work to Home / Home to Work') {
                                            if ((valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementHomeTravel,
                                                        false) ==
                                                    true) &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) >
                                                    _model.costPageState!)) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'MonthlyReimbursementRemaining':
                                                        FieldValue.increment(
                                                            -(((justifyPageExpensesRecord
                                                                            .miles ??
                                                                        0) *
                                                                    0.20)
                                                                .toDouble())),
                                                  },
                                                ),
                                              });

                                              await justifyPageExpensesRecord
                                                  .reference
                                                  .update(
                                                      createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                            } else {
                                              if ((valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) >
                                                      0.0) &&
                                                  (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementHomeTravel,
                                                          false) ==
                                                      true) &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) <
                                                      _model.costPageState!)) {
                                                _model.costPageState = _model
                                                        .costPageState! +
                                                    (-valueOrDefault(
                                                            currentUserDocument
                                                                ?.monthlyReimbursementRemaining,
                                                            0.0)
                                                        .abs());
                                                safeSetState(() {});

                                                await widget!.expense!.update(
                                                    createExpensesRecordData(
                                                  cost: _model.costPageState,
                                                ));

                                                await currentUserReference!
                                                    .update(
                                                        createUsersRecordData(
                                                  monthlyReimbursementRemaining:
                                                      0.0,
                                                ));
                                              }
                                            }
                                          } else {
                                            if ((valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementWorkplaceTravel,
                                                        false) ==
                                                    true) &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) >
                                                    _model.costPageState!)) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'MonthlyReimbursementRemaining':
                                                        FieldValue.increment(
                                                            -(((justifyPageExpensesRecord
                                                                            .miles ??
                                                                        0) *
                                                                    0.20)
                                                                .toDouble())),
                                                  },
                                                ),
                                              });

                                              await justifyPageExpensesRecord
                                                  .reference
                                                  .update(
                                                      createExpensesRecordData(
                                                cost: 0.0,
                                              ));
                                            } else {
                                              if ((valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) >
                                                      0.0) &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0) <
                                                      _model.costPageState!) &&
                                                  (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementWorkplaceTravel,
                                                          false) ==
                                                      true)) {
                                                _model.costPageState = _model
                                                        .costPageState! +
                                                    (-valueOrDefault(
                                                            currentUserDocument
                                                                ?.monthlyReimbursementRemaining,
                                                            0.0)
                                                        .abs());
                                                safeSetState(() {});

                                                await widget!.expense!.update(
                                                    createExpensesRecordData(
                                                  cost: _model.costPageState,
                                                ));

                                                await currentUserReference!
                                                    .update(
                                                        createUsersRecordData(
                                                  monthlyReimbursementRemaining:
                                                      0.0,
                                                ));
                                              }
                                            }
                                          }
                                        }
                                      } else if (justifyPageExpensesRecord
                                              .category ==
                                          'workFromHome') {
                                        if (valueOrDefault<bool>(
                                                currentUserDocument?.paye,
                                                false) ==
                                            true) {
                                          await justifyPageExpensesRecord
                                              .reference
                                              .update(createExpensesRecordData(
                                            cost: ((justifyPageExpensesRecord
                                                            .wfhWeeks ??
                                                        0) *
                                                    6)
                                                .toDouble(),
                                          ));
                                        } else {
                                          if (justifyPageExpensesRecord
                                                  .wfhFixedOrVariable ==
                                              'fixed') {
                                            await widget!.expense!.update(
                                                createExpensesRecordData(
                                              cost: justifyPageExpensesRecord
                                                      .wfhExpenseCost *
                                                  (justifyPageExpensesRecord
                                                          .wfhBusinessRooms /
                                                      justifyPageExpensesRecord
                                                          .wfhTotalRooms),
                                            ));
                                          } else {
                                            if (justifyPageExpensesRecord
                                                    .wfhExpenseType ==
                                                'Broadband & telephone') {
                                              await widget!.expense!.update(
                                                  createExpensesRecordData(
                                                cost: justifyPageExpensesRecord
                                                        .wfhExpenseCost *
                                                    (justifyPageExpensesRecord
                                                            .wfhPercentUsage /
                                                        100),
                                              ));
                                            } else {
                                              await widget!.expense!.update(
                                                  createExpensesRecordData(
                                                cost: justifyPageExpensesRecord
                                                        .wfhExpenseCost *
                                                    (justifyPageExpensesRecord
                                                            .wfhBusinessRooms /
                                                        justifyPageExpensesRecord
                                                            .wfhTotalRooms) *
                                                    (justifyPageExpensesRecord
                                                            .wfhPercentUsage /
                                                        100),
                                              ));
                                            }
                                          }
                                        }
                                      } else if (justifyPageExpensesRecord
                                              .category ==
                                          'equipment') {
                                        if ((justifyPageExpensesRecord
                                                    .dualUsage ==
                                                true) &&
                                            (justifyPageExpensesRecord
                                                    .dualPercentage !=
                                                null)) {
                                          await widget!.expense!
                                              .update(createExpensesRecordData(
                                            cost:
                                                justifyPageExpensesRecord.cost *
                                                    (justifyPageExpensesRecord
                                                            .dualPercentage /
                                                        100),
                                          ));
                                        }
                                      } else if (justifyPageExpensesRecord
                                              .category ==
                                          'insurance') {
                                        if ((justifyPageExpensesRecord
                                                    .insuranceUse ==
                                                'Mixed use') &&
                                            (justifyPageExpensesRecord
                                                    .insurancePercent !=
                                                null)) {
                                          await widget!.expense!
                                              .update(createExpensesRecordData(
                                            cost:
                                                justifyPageExpensesRecord.cost *
                                                    (justifyPageExpensesRecord
                                                            .insurancePercent /
                                                        100),
                                          ));
                                        }
                                      } else if ((justifyPageExpensesRecord.category ==
                                              'travel') &&
                                          ((justifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Train') ||
                                              (justifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Bus') ||
                                              (justifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Ferry') ||
                                              (justifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Airplane') ||
                                              (justifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Other'))) {
                                        _model.costPageState =
                                            justifyPageExpensesRecord.cost;
                                        safeSetState(() {});
                                        if (justifyPageExpensesRecord
                                                .travelReimbursement >
                                            0.0) {
                                          await widget!.expense!.update({
                                            ...mapToFirestore(
                                              {
                                                'cost': FieldValue.increment(
                                                    -(justifyPageExpensesRecord
                                                        .travelReimbursement)),
                                              },
                                            ),
                                          });
                                          _model.costPageState =
                                              _model.costPageState! +
                                                  (-justifyPageExpensesRecord
                                                      .travelReimbursement
                                                      .abs());
                                          safeSetState(() {});
                                          if (_model.costPageState! < 0.0) {
                                            await widget!.expense!.update(
                                                createExpensesRecordData(
                                              cost: 0.0,
                                            ));
                                            _model.costPageState = 0.0;
                                            safeSetState(() {});
                                          }
                                        }
                                        if (justifyPageExpensesRecord
                                                .journeyType ==
                                            'Work to Home / Home to Work') {
                                          if ((valueOrDefault<bool>(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementHomeTravel,
                                                      false) ==
                                                  true) &&
                                              (valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementRemaining,
                                                      0.0) >
                                                  _model.costPageState!)) {
                                            await currentUserReference!.update({
                                              ...mapToFirestore(
                                                {
                                                  'MonthlyReimbursementRemaining':
                                                      FieldValue.increment(
                                                          -(_model
                                                              .costPageState!)),
                                                },
                                              ),
                                            });
                                            _model.costPageState = 0.0;
                                            safeSetState(() {});

                                            await justifyPageExpensesRecord
                                                .reference
                                                .update(
                                                    createExpensesRecordData(
                                              cost: _model.costPageState,
                                            ));
                                          } else {
                                            if ((valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) >
                                                    0.0) &&
                                                (valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementHomeTravel,
                                                        false) ==
                                                    true) &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) <
                                                    _model.costPageState!)) {
                                              _model.costPageState = _model
                                                      .costPageState! +
                                                  (-valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0)
                                                      .abs());
                                              safeSetState(() {});

                                              await widget!.expense!.update(
                                                  createExpensesRecordData(
                                                cost: _model.costPageState,
                                              ));

                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                monthlyReimbursementRemaining:
                                                    0.0,
                                              ));
                                            }
                                          }
                                        } else {
                                          if ((valueOrDefault<bool>(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementWorkplaceTravel,
                                                      false) ==
                                                  true) &&
                                              (valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementRemaining,
                                                      0.0) >
                                                  _model.costPageState!)) {
                                            await currentUserReference!.update({
                                              ...mapToFirestore(
                                                {
                                                  'MonthlyReimbursementRemaining':
                                                      FieldValue.increment(
                                                          -(_model
                                                              .costPageState!)),
                                                },
                                              ),
                                            });
                                            _model.costPageState = 0.0;
                                            safeSetState(() {});

                                            await justifyPageExpensesRecord
                                                .reference
                                                .update(
                                                    createExpensesRecordData(
                                              cost: _model.costPageState,
                                            ));
                                          } else {
                                            if ((valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) >
                                                    0.0) &&
                                                (valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementWorkplaceTravel,
                                                        false) ==
                                                    true) &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.monthlyReimbursementRemaining,
                                                        0.0) <
                                                    _model.costPageState!)) {
                                              _model.costPageState = _model
                                                      .costPageState! +
                                                  (-valueOrDefault(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementRemaining,
                                                          0.0)
                                                      .abs());
                                              safeSetState(() {});

                                              await widget!.expense!.update(
                                                  createExpensesRecordData(
                                                cost: _model.costPageState,
                                              ));

                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                monthlyReimbursementRemaining:
                                                    0.0,
                                              ));
                                            }
                                          }
                                        }
                                      }

                                      context.pushNamed(
                                        DeductibleJustifyPageWidget.routeName,
                                        queryParameters: {
                                          'expense': serializeParam(
                                            widget!.expense,
                                            ParamType.DocumentReference,
                                          ),
                                        }.withoutNulls,
                                      );

                                      return;
                                    } else {
                                      await justifyPageExpensesRecord.reference
                                          .update(createExpensesRecordData(
                                        deductible: false,
                                      ));

                                      context.pushNamed(
                                        NonDeductiblePageWidget.routeName,
                                        queryParameters: {
                                          'expense': serializeParam(
                                            widget!.expense,
                                            ParamType.DocumentReference,
                                          ),
                                        }.withoutNulls,
                                      );

                                      return;
                                    }
                                  },
                                  text: 'Confirm',
                                  options: FFButtonOptions(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    height: 54.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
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
                      page: 'justifyPage',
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
