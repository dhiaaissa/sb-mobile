import 'package:sabeel/models/partnerModel.dart';

class FinancialResource {
  final String id;
  final String name;
  final String description;
  final String type;          // "SCHOLARSHIP"
  final DateTime startDate;
  final DateTime endDate;
  final String link;
  final PartnerModel partner;

  FinancialResource({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.link,
    required this.partner,
  });

  factory FinancialResource.fromJson(Map<String, dynamic> json) {
    return FinancialResource(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
      startDate: json['startDate'] != null
          ? DateTime.parse(json['startDate'] as String)
          : DateTime.now(),
      endDate: json['endDate'] != null
          ? DateTime.parse(json['endDate'] as String)
          : DateTime.now(),
      link: (json['link'] as String?) ?? '',
      partner: PartnerModel.fromJson(json['partner'] as Map<String, dynamic>),

    );
  }
}
