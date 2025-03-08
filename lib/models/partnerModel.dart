import 'package:sabeel/models/locationModel.dart';

class PartnerModel {
  String? id;
  String? name;
  LocationModel? location;
  String? contactName;
  String? contactOccupation;
  String? contactPhone;
  String? contactEmail;
  //todo check other attributes
  String? logo;

  PartnerModel(
      {this.id,
      this.location,
      this.name,
      this.contactEmail,
      this.contactName,
      this.contactOccupation,
      this.contactPhone,
      this.logo});

  factory PartnerModel.fromJson(Map<String, dynamic>? json) {
    return PartnerModel(
      id: json?['id'] ?? null,
      name: json?['name'] ?? null,
      location: json?['location'] != null
          ? LocationModel.fromJson(json!['location'])
          : null,
      contactName: json?['contactName'] ?? null,
      contactOccupation: json?['contactOccupation'] ?? null,
      contactPhone: json?['contactPhone'] ?? null,
      contactEmail: json?['contactEmail'] ?? null,
      logo: json?['logo'] ?? null,
    );
  }
}
