import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'privacy_policy_page_model.dart';
export 'privacy_policy_page_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class PrivacyPolicyPageWidget extends StatefulWidget {
  const PrivacyPolicyPageWidget({super.key});

  static String routeName = 'privacyPolicyPage';
  static String routePath = '/privacyPolicyPage';

  @override
  State<PrivacyPolicyPageWidget> createState() =>
      _PrivacyPolicyPageWidgetState();
}

class _PrivacyPolicyPageWidgetState extends State<PrivacyPolicyPageWidget> {
  late PrivacyPolicyPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrivacyPolicyPageModel());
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
              padding: EdgeInsetsDirectional.fromSTEB(40.0, 100.0, 40.0, 100.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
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
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 20.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    '🔐 Privacy Policy',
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
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Introduction',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'This Privacy Policy explains how Smudger (“we”, “our”, “us”) collects, uses, stores and protects your personal information when you use our mobile application. Smudger is designed to help PAYE employees and self-employed workers record and track tax-deductible expenses. We are committed to protecting your privacy and ensuring your data is handled securely and transparently in accordance with the UK General Data Protection Regulation (UK GDPR) and the Data Protection Act 2018.\n\nBy using Smudger, you agree to the terms set out in this Privacy Policy. If you do not agree, you should not use the application.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Data Controller',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'For the purposes of the UK GDPR, Smudger is the data controller responsible for your personal data. All data you provide to us is uploaded to and stored securely in Google Firebase services, which act as our data processor.\n\nIf you have any questions or requests regarding this policy or your data, you may contact us at:\nEmail: smudgersupport@protonmail.com',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Information We Collect',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'Smudger collects account details linked to your login, the expense records you create, the evidence you upload such as receipts or tickets, and the answers you provide in the decision flow. We also store the deductible status generated by the app together with versioning and audit logs so that changes and decisions are recorded accurately.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'How We Use Your Information',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'We use your information to provide the app’s core functions, which include recording and storing expenses, capturing evidence, and applying the decision logic to determine whether an expense may be deductible. Your information is also used to generate statistics within the app and to create exports such as PDF or ZIP files when you request them. In addition, your data helps us maintain audit trails and secure your account against unauthorised access. We do not use your information for marketing or advertising.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Data Storage and Security',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'Your data is stored securely in Google Firebase (Firestore for structured data, Storage for uploaded files, and Authentication for login). We implement appropriate technical and organisational measures to protect your information, including encryption, access controls, and Firestore security rules that restrict access to your own data.\n\nAll data is processed and stored in accordance with the UK GDPR and the Data Protection Act 2018.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Data Retention',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'We retain your data for as long as you maintain an active Smudger account. You can delete individual expenses at any time, and you can also request deletion of your entire account. When you delete your account, all associated data, including expenses, evidence and logs, is permanently erased from our systems, subject to technical delays in backups or caches.\n\nWe do not keep your information longer than necessary for the purposes described in this policy.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Your Rights',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'As a user of Smudger, you have rights under the UK GDPR and the Data Protection Act 2018 that allow you to remain in control of your personal data. You have the right to access the information we hold about you and to request corrections if any of it is inaccurate. You also have the right to request the deletion of your personal data, either in part by removing specific expenses or in full by closing your account, which results in all of your records being erased from our systems. In certain situations, you may restrict or object to how we process your information, and you have the right to request a copy of your data in a portable format so that you can store or reuse it elsewhere. Many of these rights can be exercised directly through the app by managing or deleting your records. If you would like to exercise any other rights, you can contact us at smudgersupport@protonmail.com, and we will respond in line with our legal obligations.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Children’s Privacy',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'Smudger is not intended for use by children under 16. We do not knowingly collect personal data from children. If you believe a child has provided us with information, please contact us so we can delete it.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'International Data Transfers',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'As Smudger uses Google Firebase services, your data may be processed and stored on servers located outside the United Kingdom. Where transfers occur, we rely on appropriate safeguards such as Google’s compliance with recognised data protection standards and contractual protections to ensure your rights are preserved.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Changes to This Policy',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'We may update this Privacy Policy from time to time. Any changes will be communicated within the app or by email if appropriate. Continued use of the app after changes are made constitutes acceptance of the updated policy.',
                                    textAlign: TextAlign.start,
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
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 5.0),
                                  child: Text(
                                    'Contact Us',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 40.0),
                                  child: Text(
                                    'If you have any questions, concerns, or complaints about this Privacy Policy or our handling of your personal data, please contact us at:\nEmail: smudgersupport@protonmail.com\n\nIf you are not satisfied with our response, you have the right to lodge a complaint with the Information Commissioner’s Office (ICO) in the UK.',
                                    textAlign: TextAlign.start,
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
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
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
                  page: 'privacyPolicyPage',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
