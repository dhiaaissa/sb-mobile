import 'package:sabeel/models/partnerModel.dart';

class Supportsocialmodel {
   String? id;
   String? name;
   String? description;
   String? city;
   String? offeredServices;
   String? organizer;
   String? address;
   String? link;
   DateTime? date;
   PartnerModel? partner;

   Supportsocialmodel({
     this.id,
     this.name,
     this.description,
     this.city,
     this.offeredServices,
     this.organizer,
     this.address,
     this.link,
     this.date,
     this.partner,
  });

  factory Supportsocialmodel.fromJson(Map<String, dynamic> json) {
    return Supportsocialmodel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      city: json['city'] as String?,
      offeredServices: json['offeredServices'] as String?,
      organizer: json['organizer'] as String?,
      address: json['address'] as String?,
      link: json['link'] as String?,
      date: DateTime.parse(json['date'] as String),
      partner: PartnerModel.fromJson(json['partner'] as Map<String, dynamic>),
    );
  }
}
