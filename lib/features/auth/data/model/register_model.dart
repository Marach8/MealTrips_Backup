class RegistrationModel {
  final String firstname, lastname,
  email, password;
  
  const RegistrationModel({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.password
  });

  Map<String, String> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'role': "vendor",
      'password': password,
    };
  }
}
