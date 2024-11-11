import 'package:mealtrips_vendor_v2/global_export.dart';

class TxnResponseModel {
  final bool? success;
  final String? message;
  final TxnData? data;

  TxnResponseModel({this.success, this.message, this.data});

  factory TxnResponseModel.fromJson(Map<String, dynamic> json) {
    return TxnResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? TxnData.fromJson(json['data']) : null,
    );
  }
}

class TxnData {
  final List<Txn>? data;
  final Links? links;
  final Meta? meta;

  TxnData({this.data, this.links, this.meta});

  factory TxnData.fromJson(Map<String, dynamic> json) {
    return TxnData(
      data: json['data'] != null
          ? (json['data'] as List).map((i) => Txn.fromJson(i)).toList()
          : null,
      links: json['links'] != null ? Links.fromJson(json['links']) : null,
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
    );
  }
}

class Txn {
  final int? id;
  final User? user;
  final int? amount;
  final int? totalBalance;
  final String? type;
  final String? service;
  final dynamic payment;
  final DateTime? createdAt;

  Txn({
    this.id,
    this.user,
    this.amount,
    this.totalBalance,
    this.type,
    this.service,
    this.payment,
    this.createdAt,
  });

  factory Txn.fromJson(Map<String, dynamic> json) {
    return Txn(
      id: json['id'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      amount: json['amount'],
      totalBalance: json['total_balance'],
      type: json['type'],
      service: json['service'],
      payment: json['payment'],
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
    );
  }
}

class TxnUser {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;

  TxnUser({
    this.id,
    this.email,
    this.firstname,
    this.lastname,
    this.fullname,
  });

  factory TxnUser.fromJson(Map<String, dynamic> json) {
    return TxnUser(
      id: json['id'],
      email: json['email'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      fullname: json['fullname'],
    );
  }
}
