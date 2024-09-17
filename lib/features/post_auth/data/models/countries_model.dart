class CountriesModel {
  final String? message;
  final bool? status;
  final List<dynamic>? data;
  
  CountriesModel({
    this.message,
    this.data,
    this.status
  });

  factory CountriesModel.fromJson(Map<String, dynamic> json)
    => CountriesModel(
      message: json['message'],
      status: json['status'],
      data: json['data']?.map((countryJson) => CountryData.fromJson(countryJson))
          .toList()
    );
}


class CountryData{
  final int? id;
  final String? sortName,
  name, phoneCode, 
  createdAt, updatedAt;

  CountryData({
    this.id,
    this.createdAt,
    this.name,
    this.phoneCode,
    this.sortName,
    this.updatedAt
  });

  factory CountryData.fromJson(Map<String, dynamic> json)
    => CountryData(
      id: json['id'],
      sortName: json['sortname'],
      name: json['name'],
      phoneCode: json['phonecode'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at']
    );
}