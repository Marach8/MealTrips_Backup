class RegistrationModel {
  final String firstname,
  type, lastname,
  email, businessName,
  prepTime, password;
  
  const RegistrationModel({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.type,
    required this.businessName,
    required this.prepTime,
    required this.password
  });

  Map<String, String> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'role': "vendor",
      'business_name': businessName,
      'prep_time': prepTime,
      'password': password,
      'type': type
    };
  }
}
