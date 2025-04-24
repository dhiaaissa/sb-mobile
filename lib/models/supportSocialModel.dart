import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/partnerModel.dart';

class Supportsocialmodel {
  final String id;
  final String name;
  final String description;
  final String link;
  final String type; // e.g. "FACILITY"
  final String city;
  final String offeredServices; // Can be processed into a List<String> if needed.
  final String organizer;
  final String address;
  final String? resourceCity;
  final DateTime date;
  final PartnerModel partner;
  LocationModel? location;


  Supportsocialmodel({
    required this.id,
    required this.name,
    this.location,
    required this.description,
    required this.link,
    required this.type,
    required this.city,
    required this.offeredServices,
    required this.organizer,
    required this.address,
    required this.date,
    required this.partner,
    this.resourceCity
  });

  factory Supportsocialmodel.fromJson(Map<String, dynamic> json) {
    return Supportsocialmodel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      location: json?['location'] != null
          ? LocationModel.fromJson(json!['location'])
          : null,
      link: json['link'] as String? ?? '',
      type: json['type'] as String? ?? '',
      city: json['city'] as String? ?? '',
      offeredServices: json['offeredServices'] as String? ?? '',
      organizer: json['organizer'] as String? ?? '',
      address: json['address'] as String? ?? '',
      date: json['date'] != null ? DateTime.parse(json['date'] as String) : DateTime.now(),
      partner: PartnerModel.fromJson(json['partner'] as Map<String, dynamic>),
      resourceCity: json['resourceCity'] ?? null
    );
  }

  // Override toString to provide a meaningful output
  @override
  String toString() {
    return 'Supportsocialmodel{id: $id, name: $name, description: $description, link: $link, type: $type, city: $city, offeredServices: $offeredServices, organizer: $organizer, address: $address, date: $date, resourceCity: $resourceCity, partner: $partner}';
  }
}