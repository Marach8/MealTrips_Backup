class ResendCodeModel {
  final String email;
  
  const ResendCodeModel({
    required this.email,
  });

  Map<String, String> toJson() {
    return {'email': email,};
  }
}