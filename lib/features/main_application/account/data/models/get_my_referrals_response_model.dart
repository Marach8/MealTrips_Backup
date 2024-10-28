class MyReferralsResponseModel {
  final bool? success;
  final String? message;
  final ReferralsData? data;

  MyReferralsResponseModel({this.success, this.message, this.data});

  factory MyReferralsResponseModel.fromJson(Map<String, dynamic> json) {
    return MyReferralsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? ReferralsData.fromJson(json['data']) : null,
    );
  }
}

class ReferralsData {
  final List<Referral>? data;
  final PaginationLinks? links;
  final PaginationMeta? meta;

  ReferralsData({this.data, this.links, this.meta});

  factory ReferralsData.fromJson(Map<String, dynamic> json) {
    return ReferralsData(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Referral.fromJson(e))
          .toList(),
      links: json['links'] != null ? PaginationLinks.fromJson(json['links']) : null,
      meta: json['meta'] != null ? PaginationMeta.fromJson(json['meta']) : null,
    );
  }
}

class Referral {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;
  final DateTime? dateRegistered;

  Referral({
    this.id,
    this.email,
    this.firstname,
    this.lastname,
    this.fullname,
    this.dateRegistered,
  });

  factory Referral.fromJson(Map<String, dynamic> json) {
    return Referral(
      id: json['id'] as int?,
      email: json['email'] as String?,
      firstname: json['firstname'] as String?,
      lastname: json['lastname'] as String?,
      fullname: json['fullname'] as String?,
      dateRegistered: json['date_registered'] != null
          ? DateTime.parse(json['date_registered'])
          : null,
    );
  }
}

class PaginationLinks {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  PaginationLinks({this.first, this.last, this.prev, this.next});

  factory PaginationLinks.fromJson(Map<String, dynamic> json) {
    return PaginationLinks(
      first: json['first'] as String?,
      last: json['last'] as String?,
      prev: json['prev'] as String?,
      next: json['next'] as String?,
    );
  }
}

class PaginationMeta {
  final int? currentPage;
  final int? from;
  final int? lastPage;
  final List<PageLink>? links;
  final String? path;
  final int? perPage;
  final int? to;
  final int? total;

  PaginationMeta({
    this.currentPage,
    this.from,
    this.lastPage,
    this.links,
    this.path,
    this.perPage,
    this.to,
    this.total,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      currentPage: json['current_page'] as int?,
      from: json['from'] as int?,
      lastPage: json['last_page'] as int?,
      links: (json['links'] as List<dynamic>?)
          ?.map((e) => PageLink.fromJson(e))
          .toList(),
      path: json['path'] as String?,
      perPage: json['per_page'] as int?,
      to: json['to'] as int?,
      total: json['total'] as int?,
    );
  }
}

class PageLink {
  final String? url;
  final String? label;
  final bool? active;

  PageLink({this.url, this.label, this.active});

  factory PageLink.fromJson(Map<String, dynamic> json) {
    return PageLink(
      url: json['url'] as String?,
      label: json['label'] as String?,
      active: json['active'] as bool?,
    );
  }
}