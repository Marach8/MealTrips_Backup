class RegisterModel {
  final String firstname;
  final String lastname;
  final String email;
  final String businessName;
  final String prepTime;
  final String password;
  const RegisterModel(
      {required this.firstname,
      required this.lastname,
      required this.email,
      required this.businessName,
      required this.prepTime,
      required this.password});

  Map<String, Object?> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'role': "vendor",
      'business_name': businessName,
      'prep_time': prepTime,
      'password': password
    };
  }
}
