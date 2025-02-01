class RegistrationModel {
  final String firstname, lastname,
  email, password, phone;
  final String? referralCode;

  
  const RegistrationModel({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.password,
    required this.phone,
    this.referralCode
  });

  Map<String, dynamic> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'role': "vendor",
      'password': password,
      'phone': phone,
      "live_in_benue" : 1,
      'referral_code': referralCode
    };
  }
}
