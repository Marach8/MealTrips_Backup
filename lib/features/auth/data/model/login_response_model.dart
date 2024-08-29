// To parse this JSON data, do
//
//     final loginModel = loginModelFromJson(jsonString);


// LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

// String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginResponseModel {
    final bool? success;
    final String? message;
    final Data? data;
    final String? token;

    LoginResponseModel({
        this.success,
        this.message,
        this.data,
        this.token,
    });

    factory LoginResponseModel.fromJson(Map<String, dynamic> json) => LoginResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        token: json["token"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
        "token": token,
    };
}

class Data {
    final int? id;
    final String? email;
    final String? firstname;
    final String? lastname;
    final String? fullname;
    final String? emailVerificationStatus;
    final String? role;
    final dynamic dob;
    final dynamic gender;
    final dynamic phone;
    final dynamic photo;
    final Lga? state;
    final Lga? lga;
    final Profile? profile;

    Data({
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
        this.state,
        this.lga,
        this.profile,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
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
        state: json["state"] == null ? null : Lga.fromJson(json["state"]),
        lga: json["lga"] == null ? null : Lga.fromJson(json["lga"]),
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

class Lga {
    final int? id;
    final String? name;

    Lga({
        this.id,
        this.name,
    });

    factory Lga.fromJson(Map<String, dynamic> json) => Lga(
        id: json["id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
    };
}

class Profile {
    final String? userId;

    Profile({
        this.userId,
    });

    factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        userId: json["user_id"],
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
    };
}
