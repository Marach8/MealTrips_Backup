class ResetPasswordModel {
  final String email,
  password, confirmPassword, code;
  
  const ResetPasswordModel({
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.code
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'password_confirmation': confirmPassword,
      'code': code
    };
  }
}