class OtpVerificationModel {
  final String email, code;
  
  const OtpVerificationModel({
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