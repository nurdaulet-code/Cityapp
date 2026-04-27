class CityModel {
  List<Datum> data;

  CityModel({
    required this.data,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String name;
  String countryCode;
  String stateCode;
  String latitude;
  String longitude;

  Datum({
    required this.name,
    required this.countryCode,
    required this.stateCode,
    required this.latitude,
    required this.longitude,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        name: json["name"] ?? "",
        countryCode: json["countryCode"] ?? "",
        stateCode: json["stateCode"] ?? "",
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "countryCode": countryCode,
        "stateCode": stateCode,
        "latitude": latitude,
        "longitude": longitude,
      };
}