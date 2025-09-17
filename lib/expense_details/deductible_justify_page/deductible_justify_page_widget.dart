import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'deductible_justify_page_model.dart';
export 'deductible_justify_page_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class DeductibleJustifyPageWidget extends StatefulWidget {
  const DeductibleJustifyPageWidget({
    super.key,
    required this.expense,
  });

  final DocumentReference? expense;

  static String routeName = 'deductibleJustifyPage';
  static String routePath = '/deductibleJustifyPage';

  @override
  State<DeductibleJustifyPageWidget> createState() =>
      _DeductibleJustifyPageWidgetState();
}

class _DeductibleJustifyPageWidgetState
    extends State<DeductibleJustifyPageWidget> {
  late DeductibleJustifyPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DeductibleJustifyPageModel());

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
            backgroundColor: Theme.of(context).tertiary,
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

        final deductibleJustifyPageExpensesRecord = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Theme.of(context).tertiary,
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
                                              .secondaryBackground,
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
                                            percent: 1.0,
                                            lineHeight: 6.0,
                                            animation: true,
                                            animateFromLastPercent: true,
                                            progressColor:
                                                Theme.of(context)
                                                    .secondaryBackground,
                                            backgroundColor:
                                                Theme.of(context)
                                                    .primaryText,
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
                                  'It looks like this could be a tax-deductible expense! 🎉',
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
                                        color: Theme.of(context)
                                            .secondaryBackground,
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
                                    0.0, 0.0, 0.0, 40.0),
                                child: Text(
                                  'Based on HMRC guidance, this expense may be deductible. Consult HMRC or a qualified adviser before filing.\n\nWe’ve saved the evidence and reasoning so you’ll have a record for your claim.',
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
                                        color: Theme.of(context)
                                            .secondaryBackground,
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
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .secondaryBackground,
                                    borderRadius: BorderRadius.circular(14.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: AuthUserStreamWidget(
                                    builder: (context) => TextFormField(
                                      controller: _model
                                              .descriptionFieldTextController ??=
                                          TextEditingController(
                                        text: () {
                                          if (deductibleJustifyPageExpensesRecord.category ==
                                              'meal') {
                                            return 'This meal at ${deductibleJustifyPageExpensesRecord.restaurantName} was wholly and necessarily incurred on ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)} whilst traveling ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .journeyType ==
                                                  'Between Workplaces') {
                                                return 'between workplaces';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .journeyType ==
                                                  'Work to Home / Home to Work') {
                                                return 'between my home and a workplace';
                                              } else {
                                                return deductibleJustifyPageExpensesRecord
                                                    .journeyType;
                                              }
                                            }()} as part of my duties ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Permanent') {
                                                return 'at my permanent workplace';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Work from Home') {
                                                return ' whilst working from home';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Temporary') {
                                                return 'at my temporary workplace';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Itinerant') {
                                                return 'as an itinerant worker with no permanent workplace';
                                              } else {
                                                return deductibleJustifyPageExpensesRecord
                                                    .workplaceType;
                                              }
                                            }()}. The meal was not consumed at or near my home. It was not part of a social, recreational, or personal event. The cost of the meal was ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}, which I paid personally, and the purpose of the expense was to sustain me while performing my job duties away from my usual workplace. All details have been recorded to comply with HMRC requirements for tax-deductible travel and subsistence expenses.';
                                          } else if (deductibleJustifyPageExpensesRecord.category ==
                                              'hotels') {
                                            return 'This overnight stay at ${deductibleJustifyPageExpensesRecord.hotelName} was wholly and necessarily incurred on ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)} as part of a business trip, whilst traveling ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .journeyType ==
                                                  'Between Workplaces') {
                                                return 'between workplaces';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .journeyType ==
                                                  'Work to Home / Home to Work') {
                                                return 'between my home and a workplace';
                                              } else {
                                                return deductibleJustifyPageExpensesRecord
                                                    .journeyType;
                                              }
                                            }()} as part of my duties ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Permanent') {
                                                return 'at my permanent workplace';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Work from Home') {
                                                return ' whilst working from home';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Temporary') {
                                                return 'at my temporary workplace';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Itinerant') {
                                                return 'as an itinerant worker with no permanent workplace';
                                              } else {
                                                return deductibleJustifyPageExpensesRecord
                                                    .workplaceType;
                                              }
                                            }()}. This journey required me to be away from home. The stay was directly connected to my duties and not for personal or recreational purposes. The cost of the hotel was ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}, paid by me, with receipts retained. This was necessary as I could not reasonably return home the same day.';
                                          } else if ((deductibleJustifyPageExpensesRecord.category == 'travel') &&
                                              ((deductibleJustifyPageExpensesRecord.vehicleJourney == 'Own Car/Van') ||
                                                  (deductibleJustifyPageExpensesRecord.vehicleJourney ==
                                                      'Own Motorbike') ||
                                                  (deductibleJustifyPageExpensesRecord.vehicleJourney ==
                                                      'Own Bicycle'))) {
                                            return 'This journey took place on ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)}, starting at ${deductibleJustifyPageExpensesRecord.postcodeStart} and ending at ${deductibleJustifyPageExpensesRecord.postcodeEnd}, covering ${deductibleJustifyPageExpensesRecord.miles.toString()} miles in total. The journey was ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .journeyType ==
                                                  'Between Workplaces') {
                                                return 'between workplaces';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .journeyType ==
                                                  'Work to Home / Home to Work') {
                                                return 'between my home and a workplace';
                                              } else {
                                                return deductibleJustifyPageExpensesRecord
                                                    .journeyType;
                                              }
                                            }()} as part of my duties ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Permanent') {
                                                return 'at my permanent workplace';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Work from Home') {
                                                return ' whilst working from home';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Temporary') {
                                                return 'at my temporary workplace';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Itinerant') {
                                                return 'as an itinerant worker with no permanent workplace';
                                              } else {
                                                return deductibleJustifyPageExpensesRecord
                                                    .workplaceType;
                                              }
                                            }()}. The mileage is claimed at the HMRC approved rate of ${() {
                                              if ((deductibleJustifyPageExpensesRecord
                                                          .vehicleJourney ==
                                                      'Own Car/Van') &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.totalCarMiles,
                                                          0) <=
                                                      10000)) {
                                                return '45p per mile. ';
                                              } else if ((deductibleJustifyPageExpensesRecord
                                                          .vehicleJourney ==
                                                      'Own Car/Van') &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.totalCarMiles,
                                                          0) >=
                                                      10000)) {
                                                return '25p per mile. ';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Own Motorbike') {
                                                return '24p per mile. ';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .vehicleJourney ==
                                                  'Own Bicycle') {
                                                return '20p per mile. ';
                                              } else {
                                                return '';
                                              }
                                            }()}${(valueOrDefault(currentUserDocument?.totalCarMiles, 0) >= 0) && (deductibleJustifyPageExpensesRecord.vehicleJourney == 'Own Car/Van') ? 'Including this journey, I have driven ${valueOrDefault(currentUserDocument?.totalCarMiles, 0).toString()} miles in my own car this tax year. ' : ' '}${() {
                                              if ((valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementHomeTravel,
                                                          false) ==
                                                      true) &&
                                                  (deductibleJustifyPageExpensesRecord
                                                          .journeyType ==
                                                      'Work to Home / Home to Work')) {
                                                return 'I receive monthly reimbursement from my employer for qualifying journies between work and home of ${formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementAmount,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                )} per month. I have ${formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementRemaining,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                )} of this remaining for the current month. ';
                                              } else if ((valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementWorkplaceTravel,
                                                          false) ==
                                                      true) &&
                                                  (deductibleJustifyPageExpensesRecord
                                                          .journeyType ==
                                                      'Between Workplaces')) {
                                                return 'I receive monthly reimbursement from my employer for qualifying journies between workplaces of ${formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementAmount,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                )} per month. I have ${formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementRemaining,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                )} of this remaining for the current month. ';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .travelReimbursement !=
                                                  null) {
                                                return '';
                                              } else {
                                                return '';
                                              }
                                            }()}${deductibleJustifyPageExpensesRecord.travelReimbursement > 0.0 ? 'I received ${formatNumber(
                                                deductibleJustifyPageExpensesRecord
                                                    .travelReimbursement,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )} from my employer for this journey. I am therefore only claiming relief on the remaining cost. ' : ''}The eligible expense for this journey has therefore been calculated as ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. This journey was wholly for business purposes and not part of my normal commute.';
                                          } else if ((deductibleJustifyPageExpensesRecord.category == 'travel') &&
                                              !((deductibleJustifyPageExpensesRecord.vehicleJourney == 'Own Car/Van') ||
                                                  (deductibleJustifyPageExpensesRecord.vehicleJourney ==
                                                      'Own Motorbike') ||
                                                  (deductibleJustifyPageExpensesRecord.vehicleJourney ==
                                                      'Own Bicycle'))) {
                                            return 'The cost of these tickets was wholly and necessarily incurred on ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)} as part of a business journey, whilst traveling ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .journeyType ==
                                                  'Between Workplaces') {
                                                return 'between workplaces';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .journeyType ==
                                                  'Work to Home / Home to Work') {
                                                return 'between my home and a workplace';
                                              } else {
                                                return deductibleJustifyPageExpensesRecord
                                                    .journeyType;
                                              }
                                            }()} as part of my duties ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Permanent') {
                                                return 'at my permanent workplace. ';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Work from Home') {
                                                return ' whilst working from home. ';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Temporary') {
                                                return 'at my temporary workplace';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .workplaceType ==
                                                  'Itinerant') {
                                                return 'as an itinerant worker with no permanent workplace';
                                              } else {
                                                return deductibleJustifyPageExpensesRecord
                                                    .workplaceType;
                                              }
                                            }()}${() {
                                              if ((valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementHomeTravel,
                                                          false) ==
                                                      true) &&
                                                  (deductibleJustifyPageExpensesRecord
                                                          .journeyType ==
                                                      'Work to Home / Home to Work')) {
                                                return 'I receive monthly reimbursement from my employer for qualifying journies between work and home of ${formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementAmount,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                )} per month. I have ${formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementRemaining,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                )} of this remaining for the current month. ';
                                              } else if ((valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.monthlyReimbursementWorkplaceTravel,
                                                          false) ==
                                                      true) &&
                                                  (deductibleJustifyPageExpensesRecord
                                                          .journeyType ==
                                                      'Between Workplaces')) {
                                                return 'I receive monthly reimbursement from my employer for qualifying journies between workplaces of ${formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementAmount,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                )} per month. I have ${formatNumber(
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.monthlyReimbursementRemaining,
                                                      0.0),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.periodDecimal,
                                                  currency: '£',
                                                )} of this remaining for the current month. ';
                                              } else {
                                                return '';
                                              }
                                            }()}${deductibleJustifyPageExpensesRecord.travelReimbursement > 0.0 ? 'I received ${formatNumber(
                                                deductibleJustifyPageExpensesRecord
                                                    .travelReimbursement,
                                                formatType: FormatType.decimal,
                                                decimalType:
                                                    DecimalType.periodDecimal,
                                                currency: '£',
                                              )} from my employer for this journey. I am therefore only claiming relief on the remaining cost. ' : ''}The cost of the journey was ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}, paid by me, with receipts retained. This journey was wholly for business purposes and not part of my normal commute.';
                                          } else if ((deductibleJustifyPageExpensesRecord.category ==
                                                  'workFromHome') &&
                                              (deductibleJustifyPageExpensesRecord.wfhExpenseType ==
                                                  'Broadband & telephone')) {
                                            return 'The total cost of this bill for the period beginning ${dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.wfhStartDate)} to ${dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.wfhEndDate)} was ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .wfhExpenseCost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. Based on usage records and reasonable estimates, ${deductibleJustifyPageExpensesRecord.wfhPercentUsage.toString()}% of this service relates directly to business purposes. In line with HMRC guidance, I have excluded all private use and restricted the deduction to the business proportion only.';
                                          } else if ((deductibleJustifyPageExpensesRecord.category ==
                                                  'workFromHome') &&
                                              (deductibleJustifyPageExpensesRecord.wfhExpenseType !=
                                                  'Broadband & telephone') &&
                                              (deductibleJustifyPageExpensesRecord
                                                      .wfhFixedOrVariable ==
                                                  'variable')) {
                                            return 'The total cost of this bill for ${deductibleJustifyPageExpensesRecord.wfhExpenseType} for the period beginning ${dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.wfhStartDate)} to ${dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.wfhEndDate)} was ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .wfhExpenseCost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. My property contains ${deductibleJustifyPageExpensesRecord.wfhTotalRooms.toString()} usable rooms, of which ${deductibleJustifyPageExpensesRecord.wfhBusinessRooms.toString()}${deductibleJustifyPageExpensesRecord.wfhBusinessRooms == 1 ? ' is used for business purposes. This room is' : ' are used for business purposes. These rooms are'} used for work on average ${deductibleJustifyPageExpensesRecord.wfhPercentUsage.toString()}% of the time. In line with HMRC guidance on reasonable apportionment, I have restricted the deduction to reflect both the proportion of the property used and the time it is used for business purposes.';
                                          } else if ((deductibleJustifyPageExpensesRecord.category ==
                                                  'workFromHome') &&
                                              (deductibleJustifyPageExpensesRecord
                                                      .wfhExpenseType !=
                                                  'Broadband & telephone') &&
                                              (deductibleJustifyPageExpensesRecord
                                                      .wfhFixedOrVariable ==
                                                  'fixed')) {
                                            return 'The total cost of this bill for ${deductibleJustifyPageExpensesRecord.wfhExpenseType} for the period beginning ${dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.wfhStartDate)} to ${dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.wfhEndDate)} was ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .wfhExpenseCost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. My property contains ${deductibleJustifyPageExpensesRecord.wfhTotalRooms.toString()} usable rooms, of which ${deductibleJustifyPageExpensesRecord.wfhBusinessRooms.toString()}${deductibleJustifyPageExpensesRecord.wfhBusinessRooms == 1 ? ' is' : ' are'} used for business purposes. As this is a fixed household cost that does not vary with time spent in the property, I have apportioned it on a room basis only. This approach accords with HMRC’s principle of a fair and reasonable allocation.';
                                          } else if (deductibleJustifyPageExpensesRecord.category ==
                                              'subscription') {
                                            return 'This subscription is to ${deductibleJustifyPageExpensesRecord.subscriptionName}${valueOrDefault<bool>(currentUserDocument?.paye, false) ? ', which is included in HMRC’s approved list of deductible professional bodies. The cost was ' : '. The cost was '}${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}, paid personally on ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)}. This membership is wholly and exclusively necessary for my job role and is not for personal use.';
                                          } else if (deductibleJustifyPageExpensesRecord.category ==
                                              'equipment') {
                                            return 'On ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)}, I purchased this for ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. This equipment is used wholly and exclusively for my job role. It is not used for personal purposes. The proof of purchase is retained as evidence.';
                                          } else if (deductibleJustifyPageExpensesRecord.category ==
                                              'clothing') {
                                            return 'On ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)}, I purchased this for ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. This clothing is used wholly and exclusively for my job role and is not suitable for everyday wear. The proof of purchase is retained as evidence.';
                                          } else if (deductibleJustifyPageExpensesRecord.category ==
                                              'insurance') {
                                            return 'On ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)}, I purchased this ${deductibleJustifyPageExpensesRecord.insuranceType} cover at a cost of ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. This policy directly protects my business and is necessary to manage risks associated with my trade. ${() {
                                              if (deductibleJustifyPageExpensesRecord
                                                      .insuranceUse ==
                                                  'Business use') {
                                                return 'The policy does not cover personal risks. ';
                                              } else if (deductibleJustifyPageExpensesRecord
                                                      .insuranceUse ==
                                                  'Mixed use') {
                                                return 'This policy covers both personal and business use, and the business element has been calculated at ${deductibleJustifyPageExpensesRecord.insurancePercent.toString()}% of the total cost, based on a fair and reasonable apportionment method. ';
                                              } else {
                                                return '';
                                              }
                                            }()}Documentation and policy schedule are retained.';
                                          } else if (deductibleJustifyPageExpensesRecord.category ==
                                              'premises') {
                                            return 'On ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)}, I incurred this cost for ${deductibleJustifyPageExpensesRecord.premisesExpenseType} at my business premises, at a cost of ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. These premises are used wholly and exclusively for the purpose of my trade and this was a vital ongoing expense, not an improvement or enhancement of the property. The proof of purchase is retained as evidence.';
                                          } else if (deductibleJustifyPageExpensesRecord.category ==
                                              'education') {
                                            return 'On ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)}, I enrolled in this ${deductibleJustifyPageExpensesRecord.educationName != null && deductibleJustifyPageExpensesRecord.educationName != '' ? '\"${deductibleJustifyPageExpensesRecord.educationName}\"' : ''} ${deductibleJustifyPageExpensesRecord.educationType == 'Other' ? 'education' : deductibleJustifyPageExpensesRecord.educationType} for a cost of ${formatNumber(
                                              deductibleJustifyPageExpensesRecord
                                                  .cost,
                                              formatType: FormatType.decimal,
                                              decimalType:
                                                  DecimalType.periodDecimal,
                                              currency: '£',
                                            )}. The course directly updates and maintains skills necessary for my existing trade, ensuring I can continue to provide services to clients. This is not for personal development or acquiring a new trade. Invoice and certificate of attendance are retained.';
                                          } else if ((deductibleJustifyPageExpensesRecord.category ==
                                                  'workFromHome') &&
                                              (valueOrDefault<bool>(currentUserDocument?.paye, false) == true)) {
                                            return 'I am claiming the HMRC flat rate allowance for working from home, as my employer required me to carry out my duties from home for ${deductibleJustifyPageExpensesRecord.wfhWeeks.toString()} weeks. This was mandated by my employer and was not a personal choice. During this period I incurred additional household costs that I would not otherwise have had, and my claim follows HMRC’s approved flat rate method rather than individual itemisation of bills.';
                                          } else {
                                            return (valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.selfEmployed,
                                                        false) ==
                                                    true
                                                ? 'This expense was incurred on ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)} at a cost of ${formatNumber(
                                                    deductibleJustifyPageExpensesRecord
                                                        .cost,
                                                    formatType:
                                                        FormatType.decimal,
                                                    decimalType: DecimalType
                                                        .periodDecimal,
                                                    currency: '£',
                                                  )} in the ordinary course of running my business. It was wholly and exclusively for business purposes, directly supporting my ability to carry out trade activities, and is not a private or personal cost. Evidence of payment is retained.'
                                                : 'This expense was incurred on ${deductibleJustifyPageExpensesRecord.expenseDate != null ? dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.expenseDate) : dateTimeFormat("d/M/y", deductibleJustifyPageExpensesRecord.createdAt)} at a cost of ${formatNumber(
                                                    deductibleJustifyPageExpensesRecord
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
                                      maxLines: null,
                                      cursorColor:
                                          Theme.of(context).primary,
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
                                    0.0, 20.0, 0.0, 20.0),
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    await widget!.expense!
                                        .update(createExpensesRecordData(
                                      userJustification: _model
                                          .descriptionFieldTextController.text,
                                    ));

                                    context.pushNamed(HomePageWidget.routeName);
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
                                        .primaryBackground,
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

                              // You will have to add an action on this rich text to go to your login page.
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 40.0),
                                child: RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Not Convinced? ',
                                        style: Theme.of(context)
                                            .bodySmall
                                            .override(
                                              font: GoogleFonts.openSans(
                                                fontWeight:
                                                    Theme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    Theme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF9BC9A9),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  Theme.of(context)
                                                      .bodySmall
                                                      .fontWeight,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                      ),
                                      TextSpan(
                                        text: 'Mark as Non-deductible',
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
                                                      .secondaryBackground,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                        mouseCursor: SystemMouseCursors.click,
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () async {
                                            await widget!.expense!.update(
                                                createExpensesRecordData(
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
                                          },
                                      )
                                    ],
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
