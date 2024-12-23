class UpdatePersonalDetailsModel {
  final String? firstname;
  final String? lastname;
  final String? phone;
  final int? bankId;
  final String? accountName, imageUrl,
  accountNumber, username;

  UpdatePersonalDetailsModel({
    this.firstname,
    this.lastname,
    this.phone,
    this.bankId,
    this.accountName,
    this.accountNumber,
    this.username,
    this.imageUrl
  });


  Map<String, dynamic> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'username':username,
      'phone': phone,
      'bank_id': bankId,
      'account_name': accountName,
      'account_number': accountNumber,
      'photo': imageUrl
    };
  }
}