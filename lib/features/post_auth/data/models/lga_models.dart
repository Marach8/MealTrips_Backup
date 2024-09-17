class LGAsModels {
  final bool? status;
  final String? message;
  final List<dynamic>? data;

  LGAsModels({
    this.status,
    this.message,
    this.data,
  });

  factory LGAsModels.fromJson(Map<String, dynamic> json)
    => LGAsModels(
      status: json['status'],
      message: json['message'],
      data: json['data']?.map((lgaJson) => LgaData.fromJson(lgaJson))
          .toList()
    );
  }


class LgaData {
  final int? id;
  final String? name;

  LgaData({
    this.id,
    this.name,
  });

  factory LgaData.fromJson(Map<String, dynamic> json) {
    return LgaData(
      id: json['id'],
      name: json['name'],
    );
  }
}