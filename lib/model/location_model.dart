class LocationModel {
  final String? name; //! Done
  final String? region; //! Done
  final String? country; //! Done
  final double? lat; //! Done
  final double? lon; //! Done
  final double? temp; //! Done
  final String? condition; //! Done
  LocationModel({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.temp,
    required this.condition,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['location']['name'],
      region: json['location']['region'],
      country: json['location']['country'],
      lat: json['location']['lat'],
      lon: json['location']['lon'],
      temp: json['current']['temp_c'],
      condition: json['current']['condition']['text'],
    );
  }
}
