import 'package:sabeel/models/locationModel.dart';

class PartnerModel {
  String? id;
  String? name;
  LocationModel? location;
  String? contactName;
  String? contactOccupation;
  String? contactPhone;
  String? contactEmail;
  String? logo;
  String? category;
  String? type;


  PartnerModel(
      {this.id,
      this.location,
      this.name,
      this.contactEmail,
      this.contactName,
      this.contactOccupation,
      this.contactPhone,
      this.logo,
      this.category,
        this.type});

  factory PartnerModel.fromJson(Map<String, dynamic>? json) {
    return PartnerModel(
      id: json?['id'] ?? null,
      name: json?['name'] ?? null,
        type: json?['type'] ?? null,

        location: json?['location'] != null
          ? LocationModel.fromJson(json!['location'])
          : null,
      contactName: json?['contactName'] ?? null,
      contactOccupation: json?['contactOccupation'] ?? null,
      contactPhone: json?['contactPhone'] ?? null,
      contactEmail: json?['contactEmail'] ?? null,
      logo: json?['logo'] ?? null,
      category: json?['category'] ?? null
    );
  }
}
