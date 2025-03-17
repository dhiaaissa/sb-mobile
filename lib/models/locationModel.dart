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
  String? address;
  String? city;
  String? state;
  String? country;
  double? lat;
  double? lng;

  LocationUserModel(
      {this.state, this.country, this.address, this.city, this.lat, this.lng});


  factory LocationUserModel.fromJson(Map<String, dynamic>? json) {
    return LocationUserModel(
      address: json?['address'] ?? null,
      city: json?['city'] ?? null,
      state: json?['state'] ?? null,
      country: json?['country'] ?? null,
      lat: (json!['latitude'] != null) ? json['latitude'].toDouble() : null,
      lng: (json['longitude'] != null) ? json['longitude'].toDouble() : null,
    );
  }

}


