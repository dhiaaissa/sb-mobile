

import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/partnerModel.dart';

class ResourcesModel {
  final String id;
  final String name;
  final String description;
  final String city;
  final String offeredServices;
  final String organizer;
  final String address;
  final String link;
  final DateTime date;
  final PartnerModel partner;
  LocationModel? location;


  ResourcesModel({
    required this.id,
    required this.name,
    this.location,

    required this.description,
    required this.city,
    required this.offeredServices,
    required this.organizer,
    required this.address,
    required this.link,
    required this.date,
    required this.partner,
  });

  factory ResourcesModel.fromJson(Map<String, dynamic> json) {
    return ResourcesModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      city: json['city'] as String,
      offeredServices: json['offeredServices'] as String,
      organizer: json['organizer'] as String,
      address: json['address'] as String,
      location: json?['location'] != null
          ? LocationModel.fromJson(json!['location'])
          : null,
      link: json['link'] as String,
      date: DateTime.parse(json['date'] as String),
      partner: PartnerModel.fromJson(json['partner'] as Map<String, dynamic>),
    );
  }
}
