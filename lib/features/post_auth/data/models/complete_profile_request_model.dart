class CompleteProfileRequestModel {
  final String businessName;
  final String type;
  final int prepTime;
  final String address;
  final int countryId;
  final int stateId;
  final int lgaId;
  final int bankId;
  final String accountName;
  final String accountNumber;
  final List<String> dayOfWeek;
  final List<String> startTime;
  final List<String> endTime;

  CompleteProfileRequestModel({
    required this.businessName,
    required this.type,
    required this.prepTime,
    required this.address,
    required this.countryId,
    required this.stateId,
    required this.lgaId,
    required this.bankId,
    required this.accountName,
    required this.accountNumber,
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
  });

  Map<String, dynamic> toJson() {
    return {
      'business_name': businessName,
      'type': type,
      'prep_time': prepTime,
      'address': address,
      'country_id': countryId,
      'state_id': stateId,
      'lga_id': lgaId,
      'bank_id': bankId,
      'account_name': accountName,
      'account_number': accountNumber,
      'day_of_week': dayOfWeek,
      'start_time': startTime,
      'end_time': endTime,
    };
  }
}