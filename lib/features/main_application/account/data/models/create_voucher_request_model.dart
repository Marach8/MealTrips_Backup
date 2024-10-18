class CreateOrEditVoucherRequestModel {
  final String name;
  final String description;
  final String? couponOption;
  final String? couponCode;
  final List<int> categories;
  final String eligibleUsers;
  final List<String>? usersEmail;
  final int usage;
  final String amountType;
  final double amount;
  final String expiryDate;

  CreateOrEditVoucherRequestModel({
    required this.name,
    required this.description,
    this.couponOption,
    this.couponCode,
    required this.categories,
    required this.eligibleUsers,
    this.usersEmail,
    required this.usage,
    required this.amountType,
    required this.amount,
    required this.expiryDate,
  });

  Map<String, dynamic> toCreateJson() {
    return {
      "name": name,
      "description": description,
      "coupon_option": couponOption,
      if (couponOption == 'manual') "coupon_code": couponCode,
      "categories": categories,
      "eligible_users": eligibleUsers,
      if (eligibleUsers == 'individuals') "users_email": usersEmail,
      "usage": usage,
      "amount_type": amountType,
      "amount": amount,
      "expiry_date": expiryDate,
    };
  }


  Map<String, dynamic> toEditJson() {
    return {
      "name": name,
      "description": description,
      "categories": categories,
      "eligible_users": eligibleUsers,
      if (eligibleUsers == 'individuals') "users_email": usersEmail,
      "usage": usage,
      "amount_type": amountType,
      "amount": amount,
      "expiry_date": expiryDate,
    };
  }
}