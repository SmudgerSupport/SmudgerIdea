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
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'terms_policy_page_model.dart';
export 'terms_policy_page_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class TermsPolicyPageWidget extends StatefulWidget {
  const TermsPolicyPageWidget({super.key});

  static String routeName = 'termsPolicyPage';
  static String routePath = '/termsPolicyPage';

  @override
  State<TermsPolicyPageWidget> createState() => _TermsPolicyPageWidgetState();
}

class _TermsPolicyPageWidgetState extends State<TermsPolicyPageWidget> {
  late TermsPolicyPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermsPolicyPageModel());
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
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(40.0, 100.0, 40.0, 120.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: ListView(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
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
                                  child: Icon(
                                    Icons.arrow_back,
                                    color: Theme.of(context)
                                        .secondaryText,
                                    size: 24.0,
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 44.0, 0.0),
                                      child: LinearPercentIndicator(
                                        percent: 0.1,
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
                                0.0, 0.0, 0.0, 40.0),
                            child: Text(
                              'Please review our Terms of Service & Privacy Policy.',
                              textAlign: TextAlign.start,
                              style: Theme.of(context)
                                  .headlineSmall
                                  .override(
                                    font: GoogleFonts.openSans(
                                      fontWeight: Theme.of(context)
                                          .headlineSmall
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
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
                            child: FFButtonWidget(
                              onPressed: () async {
                                _model.showTerms = !_model.showTerms;
                                safeSetState(() {});
                              },
                              text: 'Terms of Service',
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
                                      color: Theme.of(context)
                                          .primaryText,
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
                          if (_model.showTerms == true)
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 20.0),
                              child: Text(
                                'Welcome to Smudger. These Terms of Service (“ToS”) govern your use of the Smudger mobile application, which is operated by Smudger Labs Ltd, a company registered in England & Wales. By downloading, accessing, or using the Smudger app, you agree to be bound by these terms. If you do not agree to these terms, you must not use the app.\n\nTo use Smudger, you must be at least 18 years old. The app is primarily designed for users in the United Kingdom. Users outside the United Kingdom may use the app at their own risk, but all guidance regarding expenses and deductibility is based on UK tax rules only.\n\nSmudger helps users record and organise personal expenses, upload and manage evidence such as receipts and documents, track trends, and generate exportable reports. It is important to understand that Smudger does not provide personalised tax advice. Any indications regarding whether an expense is deductible are for informational purposes only and are based on HMRC guidance. Users remain fully responsible for their own tax filings and decisions.\n\nUsers are responsible for providing accurate and complete information and for using the app in compliance with all applicable laws. Users must not upload illegal, offensive, or harmful content and are responsible for keeping their account secure. All activity conducted under a user account is the responsibility of that account holder.\n\nAll content within the app, including code, graphics, and branding, is the property of Smudger Labs Ltd. Users are granted a limited, non-exclusive license to use the app for personal expense tracking only.\n\nSmudger is provided on an “as is” basis without warranties of any kind. Smudger Labs Ltd does not guarantee the accuracy, completeness, or reliability of the information provided. The app is not a substitute for professional tax advice, and users should consult HMRC or a qualified tax adviser for any official guidance.\n\nThe liability of Smudger Labs Ltd is limited to the amount paid by the user in the last twelve months if the user has paid for a subscription. For free users, liability is excluded to the fullest extent permitted by law. Smudger Labs Ltd shall not be liable for any indirect, incidental, or consequential losses, including missed deductions, penalties, or taxes.\n\nSmudger Labs Ltd reserves the right to suspend or terminate user accounts for misuse. Users may delete their accounts and associated data at any time. These Terms of Service may be updated by Smudger Labs Ltd, and updates will be communicated in the app. Continued use of the app constitutes acceptance of the updated terms. These Terms of Service are governed by English law, and any disputes will be subject to the exclusive jurisdiction of the courts of England and Wales.',
                                textAlign: TextAlign.start,
                                style: Theme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.openSans(
                                        fontWeight: Theme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: Theme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: Theme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 20.0),
                            child: FFButtonWidget(
                              onPressed: () async {
                                _model.showPrivacyPolicy =
                                    !_model.showPrivacyPolicy;
                                safeSetState(() {});
                              },
                              text: 'Privacy Policy',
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
                                      color: Theme.of(context)
                                          .primaryText,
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
                          if (_model.showPrivacyPolicy == true)
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 40.0),
                              child: Text(
                                'Smudger Labs Ltd (“we”, “us”) is the data controller for all personal data collected through the Smudger app. Users may contact us regarding their personal data at smudgersupport@protonmail.com.\n\nWe collect account information including name, email address, and login credentials, as well as expense information such as categories, answers, amounts, and reimbursements. Users may upload evidence such as receipts, photos, documents, and postcodes. Technical data including device information and app logs may also be collected to support app functionality and troubleshooting.\n\nWe use this data to provide the core functionality of the app, including recording expenses, generating reports, and maintaining security through audit logs. We may use Firebase Analytics to improve app functionality and monitor errors. Personal data is also processed to comply with legal obligations. We do not sell or share personal data with advertisers or third-party marketers.\n\nThe legal basis for processing your data includes your consent provided at the time of account creation, the necessity of processing to perform the contract of providing the service, and our legitimate interests in maintaining app functionality, security, and analytics.\n\nAll data is securely stored on Firebase servers. Data is encrypted both in transit and at rest. Firestore rules are configured to ensure that users can only access their own data.\n\nData may only be shared with service providers necessary for the operation of the app, such as Firebase, or with legal authorities if required by law. No personal data is shared with third-party marketers or advertisers.\n\nUsers have the right to access their data, correct errors, export or download their data, delete their account and associated data (which will be deleted immediately upon request), and withdraw consent at any time. Users may exercise these rights by contacting smudgersupport@protonmail.com.\n\nData is retained while an account is active, and all data is deleted immediately upon account deletion. The app may use Firebase Analytics to collect information for improving app functionality and monitoring errors, but no advertising tracking is performed.\n\nThe Smudger app is not intended for use by anyone under 18 years of age. This Privacy Policy may be updated periodically, and updates will be communicated through the app. Users have the right to lodge a complaint with the UK Information Commissioner’s Office (ICO) if they believe their rights under data protection laws have been violated. Further information is available at https://ico.org.uk.',
                                textAlign: TextAlign.start,
                                style: Theme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.openSans(
                                        fontWeight: Theme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: Theme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: Theme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  FFButtonWidget(
                    onPressed: () async {
                      await currentUserReference!.update(createUsersRecordData(
                        privacyPolicyAndTermsOfService: true,
                        privacyPolicyAndTermsOfServiceDate: getCurrentTimestamp,
                      ));

                      context.pushNamed(HomePageWidget.routeName);
                    },
                    text: 'Agree to Both',
                    options: FFButtonOptions(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: 54.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: wrapWithModel(
                model: _model.navbarModel,
                updateCallback: () => safeSetState(() {}),
                child: NavbarWidget(
                  page: 'termsPolicyPage',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
