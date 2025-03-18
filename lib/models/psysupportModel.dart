import 'package:sabeel/models/partnerModel.dart';

class PsychologicalSupport {
  final String id;
  final String name;
  final String description;
  final String? link;
  final String city;
  final String target;
  final String? address;
  final String responsible;
  final PartnerModel partner;

  PsychologicalSupport({
    required this.id,
    required this.name,
    required this.description,
    this.link,
    required this.city,
    required this.target,
    this.address,
    required this.responsible,
    required this.partner,
  });

  factory PsychologicalSupport.fromJson(Map<String, dynamic> json) {
    return PsychologicalSupport(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      link: json['link'] as String?,
      city: json['city'] as String? ?? '',
      target: json['target'] as String? ?? '',
      address: json['address'] as String?,
      responsible: json['responsible'] as String? ?? '',
      partner: PartnerModel.fromJson(json['partner'] as Map<String, dynamic>),
    );
  }
}
