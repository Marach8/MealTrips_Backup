class GetProgramsResponseModel {
  final bool? success;
  final String? message;
  final ProgramData? data;

  GetProgramsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetProgramsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetProgramsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? ProgramData.fromJson(json['data']) : null,
    );
  }
}

class Program {
  final String? id;
  final String? name;
  final String? programCode;
  final String? description;
  final String? endDate;
  final int? isActive;
  final String? link;

  Program({
    this.id,
    this.name,
    this.programCode,
    this.description,
    this.endDate,
    this.isActive,
    this.link,
  });

  factory Program.fromJson(Map<String, dynamic> json) {
    return Program(
      id: json['id'],
      name: json['name'],
      programCode: json['program_code'],
      description: json['description'],
      endDate: json['end_date'],
      isActive: json['is_active'],
      link: json['link'],
    );
  }
}

class PaginationLink {
  final String? url;
  final String? label;
  final bool? active;

  PaginationLink({
    this.url,
    this.label,
    this.active,
  });

  factory PaginationLink.fromJson(Map<String, dynamic> json) {
    return PaginationLink(
      url: json['url'],
      label: json['label'],
      active: json['active'],
    );
  }
}

class Links {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  Links({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      first: json['first'],
      last: json['last'],
      prev: json['prev'],
      next: json['next'],
    );
  }
}

class Meta {
  final int? currentPage;
  final int? from;
  final int? lastPage;
  final List<PaginationLink>? links;
  final String? path;
  final int? perPage;
  final int? to;
  final int? total;

  Meta({
    this.currentPage,
    this.from,
    this.lastPage,
    this.links,
    this.path,
    this.perPage,
    this.to,
    this.total,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    var linksList = json['links'] as List?;
    List<PaginationLink>? links = linksList?.map((link) => PaginationLink.fromJson(link)).toList();

    return Meta(
      currentPage: json['current_page'],
      from: json['from'],
      lastPage: json['last_page'],
      links: links,
      path: json['path'],
      perPage: json['per_page'],
      to: json['to'],
      total: json['total'],
    );
  }
}

class ProgramData {
  final List<Program>? data;
  final Links? links;
  final Meta? meta;

  ProgramData({
    this.data,
    this.links,
    this.meta,
  });

  factory ProgramData.fromJson(Map<String, dynamic> json) {
    var dataList = json['data'] as List?;
    List<Program>? programs = dataList?.map((program) => Program.fromJson(program)).toList();

    return ProgramData(
      data: programs,
      links: json['links'] != null ? Links.fromJson(json['links']) : null,
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
    );
  }
}