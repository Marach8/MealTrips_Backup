class LoginResponseModel {
  final bool? success;
  final String? message;
  final Data? data;

  LoginResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) => LoginResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}


class Data{
  final User? user;
  final String? token, email, code;

  Data({
    this.user,
    this.token,
    this.email,
    this.code
  });

  factory Data.fromJson(Map<String, dynamic> json)
    => Data(
      user: json['user'] == null ? null : User.fromJson(json['user']),
      token: json['token'],
      code: json['code'],
      email: json['email']
    );

  Map<String, dynamic> toJson() => {
    'user': user,
    'token': token
  };
}


class User {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;
  final bool? emailVerificationStatus;
  final String? role;
  final dynamic dob;
  final dynamic gender;
  final dynamic phone;
  final dynamic photo;
  final dynamic longitude;
  final dynamic latitude;
  final String? address;
  final String? isOnline;
  final StateOrLGA? state;
  final StateOrLGA? lga;
  final dynamic bank;
  final int? mealsCount;
  final int? ordersCompleted;
  final Profile? profile;

  User({
    this.id,
    this.email,
    this.firstname,
    this.lastname,
    this.fullname,
    this.emailVerificationStatus,
    this.role,
    this.dob,
    this.gender,
    this.phone,
    this.photo,
    this.latitude,
    this.longitude,
    this.state,
    this.lga,
    this.address,
    this.bank,
    this.isOnline,
    this.mealsCount,
    this.ordersCompleted,
    this.profile,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    email: json["email"],
    firstname: json["firstname"],
    lastname: json["lastname"],
    fullname: json["fullname"],
    emailVerificationStatus: json["email_verification_status"],
    role: json["role"],
    dob: json["dob"],
    gender: json["gender"],
    phone: json["phone"],
    photo: json["photo"],
    longitude: json['longitude'],
    latitude: json['latitude'],
    address: json['address'],
    isOnline: json['is_online'],
    state: json["state"] == null ? null : StateOrLGA.fromJson(json["state"]),
    lga: json["lga"] == null ? null : StateOrLGA.fromJson(json["lga"]),
    bank: json['bank'],
    mealsCount: json['meals_count'],
    ordersCompleted: json['orders_completed'],
    profile: json["profile"] == null ? null : Profile.fromJson(json["profile"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "firstname": firstname,
    "lastname": lastname,
    "fullname": fullname,
    "email_verification_status": emailVerificationStatus,
    "role": role,
    "dob": dob,
    "gender": gender,
    "phone": phone,
    "photo": photo,
    "state": state?.toJson(),
    "lga": lga?.toJson(),
    "profile": profile?.toJson(),
  };
}



class StateOrLGA {
  final int? id;
  final String? name;

  StateOrLGA({
    this.id,
    this.name,
  });

  factory StateOrLGA.fromJson(Map<String, dynamic> json) => StateOrLGA(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}


class Profile {
  final String? userId,
  businessName, prepTime,
  typeOfVendor, approvalStatus,
  isApproved;

  Profile({
    this.userId,
    this.businessName,
    this.prepTime,
    this.typeOfVendor,
    this.approvalStatus,
    this.isApproved
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    userId: json["user_id"],
    businessName: json['business_name'],
    prepTime: json['prep_time'],
    typeOfVendor: json['type'],
    approvalStatus: json['status'],
    isApproved: json['is_approved']
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    'business_name': businessName,
    'prep_time': prepTime,
    'type': typeOfVendor,
    'status': approvalStatus,
    'is_approved': isApproved
  };
}


// class LoginResponseModel {
//   final bool success;
//   final String message;
//   final User user;
//   final String token;

//   LoginResponseModel({
//     required this.success,
//     required this.message,
//     required this.user,
//     required this.token,
//   });

//   factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
//     return LoginResponseModel(
//       success: json['success'],
//       message: json['message'],
//       user: User.fromJson(json['data']['user']),
//       token: json['data']['token'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'success': success,
//       'message': message,
//       'user': user.toJson(),
//       'token': token,
//     };
//   }
// }


// class User {
//   final int id;
//   final String email;
//   final String firstname;
//   final String lastname;
//   final String fullname;
//   final bool emailVerificationStatus;
//   final String role;
//   final String? dob;
//   final String? gender;
//   final String? phone;
//   final String photo;
//   final String? longitude;
//   final String? latitude;
//   final String? address;
//   final String isOnline;
//   final String? state;
//   final String? lga;
//   final String? bank;
//   final int ordersCompleted;
//   final List<dynamic> deliveryAddress;
//   final UserProfile profile;

//   User({
//     required this.id,
//     required this.email,
//     required this.firstname,
//     required this.lastname,
//     required this.fullname,
//     required this.emailVerificationStatus,
//     required this.role,
//     this.dob,
//     this.gender,
//     this.phone,
//     required this.photo,
//     this.longitude,
//     this.latitude,
//     this.address,
//     required this.isOnline,
//     this.state,
//     this.lga,
//     this.bank,
//     required this.ordersCompleted,
//     required this.deliveryAddress,
//     required this.profile,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'],
//       email: json['email'],
//       firstname: json['firstname'],
//       lastname: json['lastname'],
//       fullname: json['fullname'],
//       emailVerificationStatus: json['email_verification_status'],
//       role: json['role'],
//       dob: json['dob'],
//       gender: json['gender'],
//       phone: json['phone'],
//       photo: json['photo'],
//       longitude: json['longitude'],
//       latitude: json['latitude'],
//       address: json['address'],
//       isOnline: json['is_online'],
//       state: json['state'],
//       lga: json['lga'],
//       bank: json['bank'],
//       ordersCompleted: json['orders_completed'],
//       deliveryAddress: List<dynamic>.from(json['delivery_address']),
//       profile: UserProfile.fromJson(json['profile']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'email': email,
//       'firstname': firstname,
//       'lastname': lastname,
//       'fullname': fullname,
//       'email_verification_status': emailVerificationStatus,
//       'role': role,
//       'dob': dob,
//       'gender': gender,
//       'phone': phone,
//       'photo': photo,
//       'longitude': longitude,
//       'latitude': latitude,
//       'address': address,
//       'is_online': isOnline,
//       'state': state,
//       'lga': lga,
//       'bank': bank,
//       'orders_completed': ordersCompleted,
//       'delivery_address': deliveryAddress,
//       'profile': profile.toJson(),
//     };
//   }
// }

// class UserProfile {
//   final String userId;

//   UserProfile({required this.userId});

//   factory UserProfile.fromJson(Map<String, dynamic> json) {
//     return UserProfile(
//       userId: json['user_id'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'user_id': userId,
//     };
//   }
// }