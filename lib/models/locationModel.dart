class LocationModel {
  String? address;
  String? city;
  String? state;
  String? country;
  double? lat;
  double? lng;

  LocationModel(
      {this.state, this.country, this.address, this.city, this.lat, this.lng});


  factory LocationModel.fromJson(Map<String, dynamic>? json) {
    return LocationModel(
      address: json?['address'] ?? null,
      city: json?['city'] ?? null,
      state: json?['state'] ?? null,
      country: json?['country'] ?? null,
      lat: (json!['lat'] != null) ? json['lat'].toDouble() : null,
      lng: (json['lng'] != null) ? json['lng'].toDouble() : null,
    );
  }

}
class LocationUserModel {
  final String? address;
  final String? city;
  final String? state;
  final String? country;
  final double? latitude;
  final double? longitude;

  LocationUserModel({
    this.address,
    this.city,
    this.state,
    this.country,
    this.latitude,
    this.longitude,
  });

  factory LocationUserModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return LocationUserModel();
    }

    return LocationUserModel(
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      latitude: json['latitude'] != null ? (json['latitude'] as num).toDouble() : null,
      longitude: json['longitude'] != null ? (json['longitude'] as num).toDouble() : null,
    );
  }
}


