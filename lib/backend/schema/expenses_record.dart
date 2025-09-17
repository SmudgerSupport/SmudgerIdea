import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ExpensesRecord extends FirestoreRecord {
  ExpensesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "cost" field.
  double? _cost;
  double get cost => _cost ?? 0.0;
  bool hasCost() => _cost != null;

  // "postcode_start" field.
  String? _postcodeStart;
  String get postcodeStart => _postcodeStart ?? '';
  bool hasPostcodeStart() => _postcodeStart != null;

  // "postcode_end" field.
  String? _postcodeEnd;
  String get postcodeEnd => _postcodeEnd ?? '';
  bool hasPostcodeEnd() => _postcodeEnd != null;

  // "deductible" field.
  bool? _deductible;
  bool get deductible => _deductible ?? false;
  bool hasDeductible() => _deductible != null;

  // "deductible_reason" field.
  String? _deductibleReason;
  String get deductibleReason => _deductibleReason ?? '';
  bool hasDeductibleReason() => _deductibleReason != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "out_pocket" field.
  bool? _outPocket;
  bool get outPocket => _outPocket ?? false;
  bool hasOutPocket() => _outPocket != null;

  // "wholly_exclusively" field.
  bool? _whollyExclusively;
  bool get whollyExclusively => _whollyExclusively ?? false;
  bool hasWhollyExclusively() => _whollyExclusively != null;

  // "user_justification" field.
  String? _userJustification;
  String get userJustification => _userJustification ?? '';
  bool hasUserJustification() => _userJustification != null;

  // "part_of_journey" field.
  bool? _partOfJourney;
  bool get partOfJourney => _partOfJourney ?? false;
  bool hasPartOfJourney() => _partOfJourney != null;

  // "partial_reimbursed" field.
  bool? _partialReimbursed;
  bool get partialReimbursed => _partialReimbursed ?? false;
  bool hasPartialReimbursed() => _partialReimbursed != null;

  // "non_reimbursed_cost" field.
  double? _nonReimbursedCost;
  double get nonReimbursedCost => _nonReimbursedCost ?? 0.0;
  bool hasNonReimbursedCost() => _nonReimbursedCost != null;

  // "non_permanent" field.
  bool? _nonPermanent;
  bool get nonPermanent => _nonPermanent ?? false;
  bool hasNonPermanent() => _nonPermanent != null;

  // "receipt_image" field.
  String? _receiptImage;
  String get receiptImage => _receiptImage ?? '';
  bool hasReceiptImage() => _receiptImage != null;

  // "receipt_image_path" field.
  String? _receiptImagePath;
  String get receiptImagePath => _receiptImagePath ?? '';
  bool hasReceiptImagePath() => _receiptImagePath != null;

  // "expense_date" field.
  DateTime? _expenseDate;
  DateTime? get expenseDate => _expenseDate;
  bool hasExpenseDate() => _expenseDate != null;

  // "journey_type" field.
  String? _journeyType;
  String get journeyType => _journeyType ?? '';
  bool hasJourneyType() => _journeyType != null;

  // "workplace_type" field.
  String? _workplaceType;
  String get workplaceType => _workplaceType ?? '';
  bool hasWorkplaceType() => _workplaceType != null;

  // "reasonable_cost" field.
  bool? _reasonableCost;
  bool get reasonableCost => _reasonableCost ?? false;
  bool hasReasonableCost() => _reasonableCost != null;

  // "not_social_entertainment" field.
  bool? _notSocialEntertainment;
  bool get notSocialEntertainment => _notSocialEntertainment ?? false;
  bool hasNotSocialEntertainment() => _notSocialEntertainment != null;

  // "not_near_home" field.
  bool? _notNearHome;
  bool get notNearHome => _notNearHome ?? false;
  bool hasNotNearHome() => _notNearHome != null;

  // "user_title" field.
  String? _userTitle;
  String get userTitle => _userTitle ?? '';
  bool hasUserTitle() => _userTitle != null;

  // "miles" field.
  int? _miles;
  int get miles => _miles ?? 0;
  bool hasMiles() => _miles != null;

  // "vehicle_journey" field.
  String? _vehicleJourney;
  String get vehicleJourney => _vehicleJourney ?? '';
  bool hasVehicleJourney() => _vehicleJourney != null;

  // "approved_subscription" field.
  bool? _approvedSubscription;
  bool get approvedSubscription => _approvedSubscription ?? false;
  bool hasApprovedSubscription() => _approvedSubscription != null;

  // "subscription_name" field.
  String? _subscriptionName;
  String get subscriptionName => _subscriptionName ?? '';
  bool hasSubscriptionName() => _subscriptionName != null;

  // "not_supplied" field.
  bool? _notSupplied;
  bool get notSupplied => _notSupplied ?? false;
  bool hasNotSupplied() => _notSupplied != null;

  // "not_vehicle" field.
  bool? _notVehicle;
  bool get notVehicle => _notVehicle ?? false;
  bool hasNotVehicle() => _notVehicle != null;

  // "dual_usage" field.
  bool? _dualUsage;
  bool get dualUsage => _dualUsage ?? false;
  bool hasDualUsage() => _dualUsage != null;

  // "dual_percentage" field.
  int? _dualPercentage;
  int get dualPercentage => _dualPercentage ?? 0;
  bool hasDualPercentage() => _dualPercentage != null;

  // "dual_actual_cost" field.
  double? _dualActualCost;
  double get dualActualCost => _dualActualCost ?? 0.0;
  bool hasDualActualCost() => _dualActualCost != null;

  // "notPPE" field.
  bool? _notPPE;
  bool get notPPE => _notPPE ?? false;
  bool hasNotPPE() => _notPPE != null;

  // "notClothing" field.
  bool? _notClothing;
  bool get notClothing => _notClothing ?? false;
  bool hasNotClothing() => _notClothing != null;

  // "notEverydayUse" field.
  bool? _notEverydayUse;
  bool get notEverydayUse => _notEverydayUse ?? false;
  bool hasNotEverydayUse() => _notEverydayUse != null;

  // "cleaningRepairTailoring" field.
  bool? _cleaningRepairTailoring;
  bool get cleaningRepairTailoring => _cleaningRepairTailoring ?? false;
  bool hasCleaningRepairTailoring() => _cleaningRepairTailoring != null;

  // "noFreeService" field.
  bool? _noFreeService;
  bool get noFreeService => _noFreeService ?? false;
  bool hasNoFreeService() => _noFreeService != null;

  // "wfhWeeks" field.
  int? _wfhWeeks;
  int get wfhWeeks => _wfhWeeks ?? 0;
  bool hasWfhWeeks() => _wfhWeeks != null;

  // "wfhMonths" field.
  int? _wfhMonths;
  int get wfhMonths => _wfhMonths ?? 0;
  bool hasWfhMonths() => _wfhMonths != null;

  // "wfhMandate" field.
  bool? _wfhMandate;
  bool get wfhMandate => _wfhMandate ?? false;
  bool hasWfhMandate() => _wfhMandate != null;

  // "wfhHoursMonth" field.
  int? _wfhHoursMonth;
  int get wfhHoursMonth => _wfhHoursMonth ?? 0;
  bool hasWfhHoursMonth() => _wfhHoursMonth != null;

  // "wfh_evidence" field.
  String? _wfhEvidence;
  String get wfhEvidence => _wfhEvidence ?? '';
  bool hasWfhEvidence() => _wfhEvidence != null;

  // "education_type" field.
  String? _educationType;
  String get educationType => _educationType ?? '';
  bool hasEducationType() => _educationType != null;

  // "education_relevancy" field.
  bool? _educationRelevancy;
  bool get educationRelevancy => _educationRelevancy ?? false;
  bool hasEducationRelevancy() => _educationRelevancy != null;

  // "education_name" field.
  String? _educationName;
  String get educationName => _educationName ?? '';
  bool hasEducationName() => _educationName != null;

  // "insurance_type" field.
  String? _insuranceType;
  String get insuranceType => _insuranceType ?? '';
  bool hasInsuranceType() => _insuranceType != null;

  // "insurance_use" field.
  String? _insuranceUse;
  String get insuranceUse => _insuranceUse ?? '';
  bool hasInsuranceUse() => _insuranceUse != null;

  // "insurance_percent" field.
  int? _insurancePercent;
  int get insurancePercent => _insurancePercent ?? 0;
  bool hasInsurancePercent() => _insurancePercent != null;

  // "initial_cost" field.
  double? _initialCost;
  double get initialCost => _initialCost ?? 0.0;
  bool hasInitialCost() => _initialCost != null;

  // "premises_solely_for_business" field.
  bool? _premisesSolelyForBusiness;
  bool get premisesSolelyForBusiness => _premisesSolelyForBusiness ?? false;
  bool hasPremisesSolelyForBusiness() => _premisesSolelyForBusiness != null;

  // "premises_expense_type" field.
  String? _premisesExpenseType;
  String get premisesExpenseType => _premisesExpenseType ?? '';
  bool hasPremisesExpenseType() => _premisesExpenseType != null;

  // "premises_vital_expense" field.
  bool? _premisesVitalExpense;
  bool get premisesVitalExpense => _premisesVitalExpense ?? false;
  bool hasPremisesVitalExpense() => _premisesVitalExpense != null;

  // "restaurant_name" field.
  String? _restaurantName;
  String get restaurantName => _restaurantName ?? '';
  bool hasRestaurantName() => _restaurantName != null;

  // "hotel_name" field.
  String? _hotelName;
  String get hotelName => _hotelName ?? '';
  bool hasHotelName() => _hotelName != null;

  // "evidence_images" field.
  List<String>? _evidenceImages;
  List<String> get evidenceImages => _evidenceImages ?? const [];
  bool hasEvidenceImages() => _evidenceImages != null;

  // "evidence_images_path" field.
  List<String>? _evidenceImagesPath;
  List<String> get evidenceImagesPath => _evidenceImagesPath ?? const [];
  bool hasEvidenceImagesPath() => _evidenceImagesPath != null;

  // "wfhExpenseType" field.
  String? _wfhExpenseType;
  String get wfhExpenseType => _wfhExpenseType ?? '';
  bool hasWfhExpenseType() => _wfhExpenseType != null;

  // "wfhStartDate" field.
  DateTime? _wfhStartDate;
  DateTime? get wfhStartDate => _wfhStartDate;
  bool hasWfhStartDate() => _wfhStartDate != null;

  // "wfhEndDate" field.
  DateTime? _wfhEndDate;
  DateTime? get wfhEndDate => _wfhEndDate;
  bool hasWfhEndDate() => _wfhEndDate != null;

  // "wfhDays" field.
  int? _wfhDays;
  int get wfhDays => _wfhDays ?? 0;
  bool hasWfhDays() => _wfhDays != null;

  // "wfhPercentUsage" field.
  int? _wfhPercentUsage;
  int get wfhPercentUsage => _wfhPercentUsage ?? 0;
  bool hasWfhPercentUsage() => _wfhPercentUsage != null;

  // "wfhExpenseCost" field.
  double? _wfhExpenseCost;
  double get wfhExpenseCost => _wfhExpenseCost ?? 0.0;
  bool hasWfhExpenseCost() => _wfhExpenseCost != null;

  // "wfhTotalRooms" field.
  int? _wfhTotalRooms;
  int get wfhTotalRooms => _wfhTotalRooms ?? 0;
  bool hasWfhTotalRooms() => _wfhTotalRooms != null;

  // "wfhBusinessRooms" field.
  int? _wfhBusinessRooms;
  int get wfhBusinessRooms => _wfhBusinessRooms ?? 0;
  bool hasWfhBusinessRooms() => _wfhBusinessRooms != null;

  // "wfhBusinessRoomsName" field.
  String? _wfhBusinessRoomsName;
  String get wfhBusinessRoomsName => _wfhBusinessRoomsName ?? '';
  bool hasWfhBusinessRoomsName() => _wfhBusinessRoomsName != null;

  // "wfhBusinessRoomPercentage" field.
  int? _wfhBusinessRoomPercentage;
  int get wfhBusinessRoomPercentage => _wfhBusinessRoomPercentage ?? 0;
  bool hasWfhBusinessRoomPercentage() => _wfhBusinessRoomPercentage != null;

  // "wfhFixedOrVariable" field.
  String? _wfhFixedOrVariable;
  String get wfhFixedOrVariable => _wfhFixedOrVariable ?? '';
  bool hasWfhFixedOrVariable() => _wfhFixedOrVariable != null;

  // "expenseReference" field.
  String? _expenseReference;
  String get expenseReference => _expenseReference ?? '';
  bool hasExpenseReference() => _expenseReference != null;

  // "travelReimbursement" field.
  double? _travelReimbursement;
  double get travelReimbursement => _travelReimbursement ?? 0.0;
  bool hasTravelReimbursement() => _travelReimbursement != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _category = snapshotData['category'] as String?;
    _type = snapshotData['type'] as String?;
    _cost = castToType<double>(snapshotData['cost']);
    _postcodeStart = snapshotData['postcode_start'] as String?;
    _postcodeEnd = snapshotData['postcode_end'] as String?;
    _deductible = snapshotData['deductible'] as bool?;
    _deductibleReason = snapshotData['deductible_reason'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _outPocket = snapshotData['out_pocket'] as bool?;
    _whollyExclusively = snapshotData['wholly_exclusively'] as bool?;
    _userJustification = snapshotData['user_justification'] as String?;
    _partOfJourney = snapshotData['part_of_journey'] as bool?;
    _partialReimbursed = snapshotData['partial_reimbursed'] as bool?;
    _nonReimbursedCost =
        castToType<double>(snapshotData['non_reimbursed_cost']);
    _nonPermanent = snapshotData['non_permanent'] as bool?;
    _receiptImage = snapshotData['receipt_image'] as String?;
    _receiptImagePath = snapshotData['receipt_image_path'] as String?;
    _expenseDate = snapshotData['expense_date'] as DateTime?;
    _journeyType = snapshotData['journey_type'] as String?;
    _workplaceType = snapshotData['workplace_type'] as String?;
    _reasonableCost = snapshotData['reasonable_cost'] as bool?;
    _notSocialEntertainment = snapshotData['not_social_entertainment'] as bool?;
    _notNearHome = snapshotData['not_near_home'] as bool?;
    _userTitle = snapshotData['user_title'] as String?;
    _miles = castToType<int>(snapshotData['miles']);
    _vehicleJourney = snapshotData['vehicle_journey'] as String?;
    _approvedSubscription = snapshotData['approved_subscription'] as bool?;
    _subscriptionName = snapshotData['subscription_name'] as String?;
    _notSupplied = snapshotData['not_supplied'] as bool?;
    _notVehicle = snapshotData['not_vehicle'] as bool?;
    _dualUsage = snapshotData['dual_usage'] as bool?;
    _dualPercentage = castToType<int>(snapshotData['dual_percentage']);
    _dualActualCost = castToType<double>(snapshotData['dual_actual_cost']);
    _notPPE = snapshotData['notPPE'] as bool?;
    _notClothing = snapshotData['notClothing'] as bool?;
    _notEverydayUse = snapshotData['notEverydayUse'] as bool?;
    _cleaningRepairTailoring = snapshotData['cleaningRepairTailoring'] as bool?;
    _noFreeService = snapshotData['noFreeService'] as bool?;
    _wfhWeeks = castToType<int>(snapshotData['wfhWeeks']);
    _wfhMonths = castToType<int>(snapshotData['wfhMonths']);
    _wfhMandate = snapshotData['wfhMandate'] as bool?;
    _wfhHoursMonth = castToType<int>(snapshotData['wfhHoursMonth']);
    _wfhEvidence = snapshotData['wfh_evidence'] as String?;
    _educationType = snapshotData['education_type'] as String?;
    _educationRelevancy = snapshotData['education_relevancy'] as bool?;
    _educationName = snapshotData['education_name'] as String?;
    _insuranceType = snapshotData['insurance_type'] as String?;
    _insuranceUse = snapshotData['insurance_use'] as String?;
    _insurancePercent = castToType<int>(snapshotData['insurance_percent']);
    _initialCost = castToType<double>(snapshotData['initial_cost']);
    _premisesSolelyForBusiness =
        snapshotData['premises_solely_for_business'] as bool?;
    _premisesExpenseType = snapshotData['premises_expense_type'] as String?;
    _premisesVitalExpense = snapshotData['premises_vital_expense'] as bool?;
    _restaurantName = snapshotData['restaurant_name'] as String?;
    _hotelName = snapshotData['hotel_name'] as String?;
    _evidenceImages = getDataList(snapshotData['evidence_images']);
    _evidenceImagesPath = getDataList(snapshotData['evidence_images_path']);
    _wfhExpenseType = snapshotData['wfhExpenseType'] as String?;
    _wfhStartDate = snapshotData['wfhStartDate'] as DateTime?;
    _wfhEndDate = snapshotData['wfhEndDate'] as DateTime?;
    _wfhDays = castToType<int>(snapshotData['wfhDays']);
    _wfhPercentUsage = castToType<int>(snapshotData['wfhPercentUsage']);
    _wfhExpenseCost = castToType<double>(snapshotData['wfhExpenseCost']);
    _wfhTotalRooms = castToType<int>(snapshotData['wfhTotalRooms']);
    _wfhBusinessRooms = castToType<int>(snapshotData['wfhBusinessRooms']);
    _wfhBusinessRoomsName = snapshotData['wfhBusinessRoomsName'] as String?;
    _wfhBusinessRoomPercentage =
        castToType<int>(snapshotData['wfhBusinessRoomPercentage']);
    _wfhFixedOrVariable = snapshotData['wfhFixedOrVariable'] as String?;
    _expenseReference = snapshotData['expenseReference'] as String?;
    _travelReimbursement =
        castToType<double>(snapshotData['travelReimbursement']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('expenses')
          : FirebaseFirestore.instance.collectionGroup('expenses');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('expenses').doc(id);

  static Stream<ExpensesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ExpensesRecord.fromSnapshot(s));

  static Future<ExpensesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ExpensesRecord.fromSnapshot(s));

  static ExpensesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ExpensesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ExpensesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ExpensesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ExpensesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ExpensesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createExpensesRecordData({
  String? category,
  String? type,
  double? cost,
  String? postcodeStart,
  String? postcodeEnd,
  bool? deductible,
  String? deductibleReason,
  DateTime? createdAt,
  bool? outPocket,
  bool? whollyExclusively,
  String? userJustification,
  bool? partOfJourney,
  bool? partialReimbursed,
  double? nonReimbursedCost,
  bool? nonPermanent,
  String? receiptImage,
  String? receiptImagePath,
  DateTime? expenseDate,
  String? journeyType,
  String? workplaceType,
  bool? reasonableCost,
  bool? notSocialEntertainment,
  bool? notNearHome,
  String? userTitle,
  int? miles,
  String? vehicleJourney,
  bool? approvedSubscription,
  String? subscriptionName,
  bool? notSupplied,
  bool? notVehicle,
  bool? dualUsage,
  int? dualPercentage,
  double? dualActualCost,
  bool? notPPE,
  bool? notClothing,
  bool? notEverydayUse,
  bool? cleaningRepairTailoring,
  bool? noFreeService,
  int? wfhWeeks,
  int? wfhMonths,
  bool? wfhMandate,
  int? wfhHoursMonth,
  String? wfhEvidence,
  String? educationType,
  bool? educationRelevancy,
  String? educationName,
  String? insuranceType,
  String? insuranceUse,
  int? insurancePercent,
  double? initialCost,
  bool? premisesSolelyForBusiness,
  String? premisesExpenseType,
  bool? premisesVitalExpense,
  String? restaurantName,
  String? hotelName,
  String? wfhExpenseType,
  DateTime? wfhStartDate,
  DateTime? wfhEndDate,
  int? wfhDays,
  int? wfhPercentUsage,
  double? wfhExpenseCost,
  int? wfhTotalRooms,
  int? wfhBusinessRooms,
  String? wfhBusinessRoomsName,
  int? wfhBusinessRoomPercentage,
  String? wfhFixedOrVariable,
  String? expenseReference,
  double? travelReimbursement,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'category': category,
      'type': type,
      'cost': cost,
      'postcode_start': postcodeStart,
      'postcode_end': postcodeEnd,
      'deductible': deductible,
      'deductible_reason': deductibleReason,
      'created_at': createdAt,
      'out_pocket': outPocket,
      'wholly_exclusively': whollyExclusively,
      'user_justification': userJustification,
      'part_of_journey': partOfJourney,
      'partial_reimbursed': partialReimbursed,
      'non_reimbursed_cost': nonReimbursedCost,
      'non_permanent': nonPermanent,
      'receipt_image': receiptImage,
      'receipt_image_path': receiptImagePath,
      'expense_date': expenseDate,
      'journey_type': journeyType,
      'workplace_type': workplaceType,
      'reasonable_cost': reasonableCost,
      'not_social_entertainment': notSocialEntertainment,
      'not_near_home': notNearHome,
      'user_title': userTitle,
      'miles': miles,
      'vehicle_journey': vehicleJourney,
      'approved_subscription': approvedSubscription,
      'subscription_name': subscriptionName,
      'not_supplied': notSupplied,
      'not_vehicle': notVehicle,
      'dual_usage': dualUsage,
      'dual_percentage': dualPercentage,
      'dual_actual_cost': dualActualCost,
      'notPPE': notPPE,
      'notClothing': notClothing,
      'notEverydayUse': notEverydayUse,
      'cleaningRepairTailoring': cleaningRepairTailoring,
      'noFreeService': noFreeService,
      'wfhWeeks': wfhWeeks,
      'wfhMonths': wfhMonths,
      'wfhMandate': wfhMandate,
      'wfhHoursMonth': wfhHoursMonth,
      'wfh_evidence': wfhEvidence,
      'education_type': educationType,
      'education_relevancy': educationRelevancy,
      'education_name': educationName,
      'insurance_type': insuranceType,
      'insurance_use': insuranceUse,
      'insurance_percent': insurancePercent,
      'initial_cost': initialCost,
      'premises_solely_for_business': premisesSolelyForBusiness,
      'premises_expense_type': premisesExpenseType,
      'premises_vital_expense': premisesVitalExpense,
      'restaurant_name': restaurantName,
      'hotel_name': hotelName,
      'wfhExpenseType': wfhExpenseType,
      'wfhStartDate': wfhStartDate,
      'wfhEndDate': wfhEndDate,
      'wfhDays': wfhDays,
      'wfhPercentUsage': wfhPercentUsage,
      'wfhExpenseCost': wfhExpenseCost,
      'wfhTotalRooms': wfhTotalRooms,
      'wfhBusinessRooms': wfhBusinessRooms,
      'wfhBusinessRoomsName': wfhBusinessRoomsName,
      'wfhBusinessRoomPercentage': wfhBusinessRoomPercentage,
      'wfhFixedOrVariable': wfhFixedOrVariable,
      'expenseReference': expenseReference,
      'travelReimbursement': travelReimbursement,
    }.withoutNulls,
  );

  return firestoreData;
}

class ExpensesRecordDocumentEquality implements Equality<ExpensesRecord> {
  const ExpensesRecordDocumentEquality();

  @override
  bool equals(ExpensesRecord? e1, ExpensesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.category == e2?.category &&
        e1?.type == e2?.type &&
        e1?.cost == e2?.cost &&
        e1?.postcodeStart == e2?.postcodeStart &&
        e1?.postcodeEnd == e2?.postcodeEnd &&
        e1?.deductible == e2?.deductible &&
        e1?.deductibleReason == e2?.deductibleReason &&
        e1?.createdAt == e2?.createdAt &&
        e1?.outPocket == e2?.outPocket &&
        e1?.whollyExclusively == e2?.whollyExclusively &&
        e1?.userJustification == e2?.userJustification &&
        e1?.partOfJourney == e2?.partOfJourney &&
        e1?.partialReimbursed == e2?.partialReimbursed &&
        e1?.nonReimbursedCost == e2?.nonReimbursedCost &&
        e1?.nonPermanent == e2?.nonPermanent &&
        e1?.receiptImage == e2?.receiptImage &&
        e1?.receiptImagePath == e2?.receiptImagePath &&
        e1?.expenseDate == e2?.expenseDate &&
        e1?.journeyType == e2?.journeyType &&
        e1?.workplaceType == e2?.workplaceType &&
        e1?.reasonableCost == e2?.reasonableCost &&
        e1?.notSocialEntertainment == e2?.notSocialEntertainment &&
        e1?.notNearHome == e2?.notNearHome &&
        e1?.userTitle == e2?.userTitle &&
        e1?.miles == e2?.miles &&
        e1?.vehicleJourney == e2?.vehicleJourney &&
        e1?.approvedSubscription == e2?.approvedSubscription &&
        e1?.subscriptionName == e2?.subscriptionName &&
        e1?.notSupplied == e2?.notSupplied &&
        e1?.notVehicle == e2?.notVehicle &&
        e1?.dualUsage == e2?.dualUsage &&
        e1?.dualPercentage == e2?.dualPercentage &&
        e1?.dualActualCost == e2?.dualActualCost &&
        e1?.notPPE == e2?.notPPE &&
        e1?.notClothing == e2?.notClothing &&
        e1?.notEverydayUse == e2?.notEverydayUse &&
        e1?.cleaningRepairTailoring == e2?.cleaningRepairTailoring &&
        e1?.noFreeService == e2?.noFreeService &&
        e1?.wfhWeeks == e2?.wfhWeeks &&
        e1?.wfhMonths == e2?.wfhMonths &&
        e1?.wfhMandate == e2?.wfhMandate &&
        e1?.wfhHoursMonth == e2?.wfhHoursMonth &&
        e1?.wfhEvidence == e2?.wfhEvidence &&
        e1?.educationType == e2?.educationType &&
        e1?.educationRelevancy == e2?.educationRelevancy &&
        e1?.educationName == e2?.educationName &&
        e1?.insuranceType == e2?.insuranceType &&
        e1?.insuranceUse == e2?.insuranceUse &&
        e1?.insurancePercent == e2?.insurancePercent &&
        e1?.initialCost == e2?.initialCost &&
        e1?.premisesSolelyForBusiness == e2?.premisesSolelyForBusiness &&
        e1?.premisesExpenseType == e2?.premisesExpenseType &&
        e1?.premisesVitalExpense == e2?.premisesVitalExpense &&
        e1?.restaurantName == e2?.restaurantName &&
        e1?.hotelName == e2?.hotelName &&
        listEquality.equals(e1?.evidenceImages, e2?.evidenceImages) &&
        listEquality.equals(e1?.evidenceImagesPath, e2?.evidenceImagesPath) &&
        e1?.wfhExpenseType == e2?.wfhExpenseType &&
        e1?.wfhStartDate == e2?.wfhStartDate &&
        e1?.wfhEndDate == e2?.wfhEndDate &&
        e1?.wfhDays == e2?.wfhDays &&
        e1?.wfhPercentUsage == e2?.wfhPercentUsage &&
        e1?.wfhExpenseCost == e2?.wfhExpenseCost &&
        e1?.wfhTotalRooms == e2?.wfhTotalRooms &&
        e1?.wfhBusinessRooms == e2?.wfhBusinessRooms &&
        e1?.wfhBusinessRoomsName == e2?.wfhBusinessRoomsName &&
        e1?.wfhBusinessRoomPercentage == e2?.wfhBusinessRoomPercentage &&
        e1?.wfhFixedOrVariable == e2?.wfhFixedOrVariable &&
        e1?.expenseReference == e2?.expenseReference &&
        e1?.travelReimbursement == e2?.travelReimbursement;
  }

  @override
  int hash(ExpensesRecord? e) => const ListEquality().hash([
        e?.category,
        e?.type,
        e?.cost,
        e?.postcodeStart,
        e?.postcodeEnd,
        e?.deductible,
        e?.deductibleReason,
        e?.createdAt,
        e?.outPocket,
        e?.whollyExclusively,
        e?.userJustification,
        e?.partOfJourney,
        e?.partialReimbursed,
        e?.nonReimbursedCost,
        e?.nonPermanent,
        e?.receiptImage,
        e?.receiptImagePath,
        e?.expenseDate,
        e?.journeyType,
        e?.workplaceType,
        e?.reasonableCost,
        e?.notSocialEntertainment,
        e?.notNearHome,
        e?.userTitle,
        e?.miles,
        e?.vehicleJourney,
        e?.approvedSubscription,
        e?.subscriptionName,
        e?.notSupplied,
        e?.notVehicle,
        e?.dualUsage,
        e?.dualPercentage,
        e?.dualActualCost,
        e?.notPPE,
        e?.notClothing,
        e?.notEverydayUse,
        e?.cleaningRepairTailoring,
        e?.noFreeService,
        e?.wfhWeeks,
        e?.wfhMonths,
        e?.wfhMandate,
        e?.wfhHoursMonth,
        e?.wfhEvidence,
        e?.educationType,
        e?.educationRelevancy,
        e?.educationName,
        e?.insuranceType,
        e?.insuranceUse,
        e?.insurancePercent,
        e?.initialCost,
        e?.premisesSolelyForBusiness,
        e?.premisesExpenseType,
        e?.premisesVitalExpense,
        e?.restaurantName,
        e?.hotelName,
        e?.evidenceImages,
        e?.evidenceImagesPath,
        e?.wfhExpenseType,
        e?.wfhStartDate,
        e?.wfhEndDate,
        e?.wfhDays,
        e?.wfhPercentUsage,
        e?.wfhExpenseCost,
        e?.wfhTotalRooms,
        e?.wfhBusinessRooms,
        e?.wfhBusinessRoomsName,
        e?.wfhBusinessRoomPercentage,
        e?.wfhFixedOrVariable,
        e?.expenseReference,
        e?.travelReimbursement
      ]);

  @override
  bool isValidKey(Object? o) => o is ExpensesRecord;
}
