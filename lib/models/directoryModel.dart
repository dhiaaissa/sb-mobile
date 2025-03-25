import 'package:sabeel/models/locationModel.dart';

class DirectoryModel {
  final String? id;
  final String? type;
  final String? name;
  final String? email;
  final String? address;
  final String? phoneNumber;
  final String? city;
  final String? directoryCity;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? version;
  LocationModel? location;


  DirectoryModel({
    this.id,
    this.location,
    this.type,
    this.name,
    this.email,
    this.address,
    this.phoneNumber,
    this.city,
    this.createdAt,
    this.updatedAt,
    this.version,
    this.directoryCity
  });

  factory DirectoryModel.fromJson(Map<String, dynamic> json) {
    return DirectoryModel(
      id: (json['id'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      address: (json['address'] as String?) ?? '',
      location: json?['location'] != null
          ? LocationModel.fromJson(json!['location'])
          : null,
      phoneNumber: (json['phoneNumber'] as String?) ?? '',
      city: json['city'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      version: (json['version'] as int?) ?? 0,
      directoryCity: json['directoryCity'] ?? ""
    );
  }
}
