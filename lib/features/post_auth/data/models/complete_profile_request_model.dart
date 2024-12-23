class CompleteProfileRequestModel {
  final String? businessName;
  final String? type;
  final int? prepTime;
  final String? address;
  final int? countryId;
  final int? stateId;
  final int? lgaId;
  final int? bankId;
  final String? accountName;
  final int? accountNumber;
  final List<String>? dayOfWeek;
  final List<String>? startTime;
  final List<String>? endTime;

  CompleteProfileRequestModel({
    this.businessName,
    this.type,
    this.prepTime,
    this.address,
    this.countryId,
    this.stateId,
    this.lgaId,
    this.bankId,
    this.accountName,
    this.accountNumber,
    this.dayOfWeek,
    this.startTime,
    this.endTime,
  });

  Map<String, dynamic> toJsonStage0() {
    return {
      'business_name': businessName,
      'type': type,
      'prep_time': prepTime,
    };
  }

  Map<String, dynamic> toJsonStage1() {
    return {
      'address': address,
      'country_id': countryId,
      'state_id': stateId,
      'lga_id': lgaId,
    };
  }

  Map<String, dynamic> toJsonStage2() {
    return {
      'day_of_week': dayOfWeek,
      'start_time': startTime,
      'end_time': endTime,
    };
  }

  Map<String, dynamic> toJsonStage3() {
    return {
      'bank_id': bankId,
      'account_name': accountName,
      'account_number': accountNumber,
    };
  }
}