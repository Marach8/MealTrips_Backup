class UpdatePersonalDetailsModel {
  final String? firstname;
  final String? lastname;
  final String? phone;
  final int? bankId;
  final String? accountName;
  final String? accountNumber;

  UpdatePersonalDetailsModel({
    this.firstname,
    this.lastname,
    this.phone,
    this.bankId,
    this.accountName,
    this.accountNumber,
  });


  Map<String, dynamic> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'phone': phone,
      'bank_id': bankId,
      'account_name': accountName,
      'account_number': accountNumber,
    };
  }
}