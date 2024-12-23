class StatesModel {
  final bool? status;
  final String? message;
  final List<dynamic>? data;

  StatesModel({
    this.status,
    this.message,
    this.data,
  });

  factory StatesModel.fromJson(Map<String, dynamic> json)
    => StatesModel(
      status: json['status'],
      message: json['message'],
      data: json['data']?.map((stateJson) => StateData.fromJson(stateJson))
          .toList()
    );
  }


class StateData {
  final int? id;
  final String? name;

  StateData({
    this.id,
    this.name,
  });

  factory StateData.fromJson(Map<String, dynamic> json) {
    return StateData(
      id: json['id'],
      name: json['name'],
    );
  }
}