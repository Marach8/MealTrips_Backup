class LoginModel {
  final String email, password;
  
  const LoginModel({
    required this.email,
    required this.password
  });

  Map<String, String> toJson() {
    return {
      'email': email,
      'password': password
    };
  }
}