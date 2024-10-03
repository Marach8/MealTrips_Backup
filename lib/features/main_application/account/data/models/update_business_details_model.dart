class UpdateBusinessDetailsModel {
  final String? businessName;
  final int? prepTime;
  final String? address;
  final int? countryId;
  final int? stateId;
  final int? lgaId;
  final List<String>? openingDays;
  final List<String>? startTime;
  final List<String>? endTime;

  UpdateBusinessDetailsModel({
    this.businessName,
    this.prepTime,
    this.address,
    this.countryId,
    this.stateId,
    this.lgaId,
    this.openingDays,
    this.startTime,
    this.endTime,
  });


  Map<String, dynamic> toJson() {
    return {
      'business_name': businessName,
      'prep_time': prepTime,
      'address': address,
      'country_id': countryId,
      'state_id': stateId,
      'lga_id': lgaId,
      'day_of_week': openingDays,
      'start_time': startTime,
      'end_time': endTime,
    };
  }
}