import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'file_upload_model.dart';
export 'file_upload_model.dart';

class FileUploadWidget extends StatefulWidget {
  const FileUploadWidget({
    super.key,
    required this.expense,
    this.mediaList,
  });

  final DocumentReference? expense;
  final List<FFUploadedFile>? mediaList;

  @override
  State<FileUploadWidget> createState() => _FileUploadWidgetState();
}

class _FileUploadWidgetState extends State<FileUploadWidget> {
  late FileUploadModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FileUploadModel());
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
      child: StreamBuilder<ExpensesRecord>(
        stream: ExpensesRecord.getDocument(widget!.expense!),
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

          final containerExpensesRecord = snapshot.data!;

          return Container(
            width: MediaQuery.sizeOf(context).width * 0.7,
            decoration: BoxDecoration(
              color: Theme.of(context).secondaryBackground,
              borderRadius: BorderRadius.circular(14.0),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        final selectedMedia = await selectMedia(
                          maxWidth: 1000.00,
                          maxHeight: 2000.00,
                          mediaSource: MediaSource.photoGallery,
                          multiImage: true,
                        );
                        if (selectedMedia != null &&
                            selectedMedia.every((m) =>
                                validateFileFormat(m.storagePath, context))) {
                          safeSetState(() => _model
                              .isDataUploading_localEvidenceGallery = true);
                          var selectedUploadedFiles = <FFUploadedFile>[];

                          var downloadUrls = <String>[];
                          try {
                            selectedUploadedFiles = selectedMedia
                                .map((m) => FFUploadedFile(
                                      name: m.storagePath.split('/').last,
                                      bytes: m.bytes,
                                      height: m.dimensions?.height,
                                      width: m.dimensions?.width,
                                      blurHash: m.blurHash,
                                    ))
                                .toList();

                            downloadUrls = (await Future.wait(
                              selectedMedia.map(
                                (m) async =>
                                    await uploadData(m.storagePath, m.bytes),
                              ),
                            ))
                                .where((u) => u != null)
                                .map((u) => u!)
                                .toList();
                          } finally {
                            _model.isDataUploading_localEvidenceGallery = false;
                          }
                          if (selectedUploadedFiles.length ==
                                  selectedMedia.length &&
                              downloadUrls.length == selectedMedia.length) {
                            safeSetState(() {
                              _model.uploadedLocalFiles_localEvidenceGallery =
                                  selectedUploadedFiles;
                              _model.uploadedFileUrls_localEvidenceGallery =
                                  downloadUrls;
                            });
                          } else {
                            safeSetState(() {});
                            return;
                          }
                        }

                        await widget!.expense!.update({
                          ...mapToFirestore(
                            {
                              'evidence_images':
                                  _model.uploadedFileUrls_localEvidenceGallery,
                            },
                          ),
                        });
                        if ((containerExpensesRecord.vehicleJourney ==
                                'Own Car/Van') ||
                            (containerExpensesRecord.vehicleJourney ==
                                'Own Motorbike') ||
                            (containerExpensesRecord.vehicleJourney ==
                                'Own Bicycle')) {
                          await widget!.expense!
                              .update(createExpensesRecordData(
                            vehicleJourney: valueOrDefault(
                                currentUserDocument?.defaultVehicle, ''),
                          ));
                        }
                        if (!((containerExpensesRecord.vehicleJourney != null &&
                                containerExpensesRecord.vehicleJourney != '') &&
                            (containerExpensesRecord.category == 'travel'))) {
                          await widget!.expense!
                              .update(createExpensesRecordData(
                            vehicleJourney: valueOrDefault(
                                currentUserDocument?.defaultVehicle, ''),
                          ));
                        }

                        context.pushNamed(
                          CostPageWidget.routeName,
                          queryParameters: {
                            'expense': serializeParam(
                              widget!.expense,
                              ParamType.DocumentReference,
                            ),
                          }.withoutNulls,
                        );
                      },
                      text: 'Open Gallery',
                      options: FFButtonOptions(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: 54.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                  FFButtonWidget(
                    onPressed: () async {
                      final selectedFiles = await selectFiles(
                        allowedExtensions: ['pdf'],
                        multiFile: true,
                      );
                      if (selectedFiles != null) {
                        safeSetState(() =>
                            _model.isDataUploading_localEvidenceFile = true);
                        var selectedUploadedFiles = <FFUploadedFile>[];

                        var downloadUrls = <String>[];
                        try {
                          selectedUploadedFiles = selectedFiles
                              .map((m) => FFUploadedFile(
                                    name: m.storagePath.split('/').last,
                                    bytes: m.bytes,
                                  ))
                              .toList();

                          downloadUrls = (await Future.wait(
                            selectedFiles.map(
                              (f) async =>
                                  await uploadData(f.storagePath, f.bytes),
                            ),
                          ))
                              .where((u) => u != null)
                              .map((u) => u!)
                              .toList();
                        } finally {
                          _model.isDataUploading_localEvidenceFile = false;
                        }
                        if (selectedUploadedFiles.length ==
                                selectedFiles.length &&
                            downloadUrls.length == selectedFiles.length) {
                          safeSetState(() {
                            _model.uploadedLocalFiles_localEvidenceFile =
                                selectedUploadedFiles;
                            _model.uploadedFileUrls_localEvidenceFile =
                                downloadUrls;
                          });
                        } else {
                          safeSetState(() {});
                          return;
                        }
                      }

                      await widget!.expense!.update({
                        ...mapToFirestore(
                          {
                            'evidence_images':
                                _model.uploadedFileUrls_localEvidenceFile,
                          },
                        ),
                      });
                      if ((containerExpensesRecord.vehicleJourney ==
                              'Own Car/Van') ||
                          (containerExpensesRecord.vehicleJourney ==
                              'Own Motorbike') ||
                          (containerExpensesRecord.vehicleJourney ==
                              'Own Bicycle')) {
                        await widget!.expense!.update(createExpensesRecordData(
                          vehicleJourney: valueOrDefault(
                              currentUserDocument?.defaultVehicle, ''),
                        ));
                      }
                      if (!((containerExpensesRecord.vehicleJourney != null &&
                              containerExpensesRecord.vehicleJourney != '') &&
                          (containerExpensesRecord.category == 'travel'))) {
                        await widget!.expense!.update(createExpensesRecordData(
                          vehicleJourney: valueOrDefault(
                              currentUserDocument?.defaultVehicle, ''),
                        ));
                      }

                      context.pushNamed(
                        CostPageWidget.routeName,
                        queryParameters: {
                          'expense': serializeParam(
                            widget!.expense,
                            ParamType.DocumentReference,
                          ),
                        }.withoutNulls,
                      );
                    },
                    text: 'Upload File',
                    options: FFButtonOptions(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: 54.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Theme.of(context).primary,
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
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
