class CodeVerificationModel {
  final String email, code;
  
  const CodeVerificationModel({
    required this.email,
    required this.code
  });

  Map<String, String> toJson() {
    return {
      'email': email,
      'code': code
    };
  }
}