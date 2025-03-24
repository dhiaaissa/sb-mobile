import 'package:sabeel/models/locationModel.dart';

class UserModel {
  final String id;
  final String? email;
  final String firstName;
  final String lastName;
  final String? fullName;
  final String? username;
  final List<String> roles;
  final String? locale;
  final String? phoneNumber;
  final String? profilePicture;
  final bool enabled;
  final bool emailVerified;
  final LocationUserModel? location;
  final DateTime? createdAt;
  final double? profilingProgress;

  // Fields related to personal information upload:
  final String? dateOfBirth;
  final String? gender;
  final String? maritalStatus;

  UserModel({
    required this.id,
     this.email,
    required this.firstName,
    required this.lastName,
    this.fullName,
    this.username,
    required this.roles,
    this.locale,
    this.phoneNumber,
    this.profilePicture,
    required this.enabled,
    required this.emailVerified,
    this.location,
    this.createdAt,
    this.dateOfBirth,
    this.gender,
    this.maritalStatus,
    this.profilingProgress
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      fullName: json['fullName'],
      username: json['username'],
      roles: List<String>.from(json['roles'] ?? []),
      locale: json['locale'],
      phoneNumber: json['phoneNumber'],
      profilePicture: json['profilePicture'],
      enabled: json['enabled'] ?? false,
      emailVerified: json['emailVerified'] ?? false,
      location: json['location'] != null ? LocationUserModel.fromJson(json['location']) : null,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      dateOfBirth: json['dateOfBirth'],
      gender: json['gender'],
      maritalStatus: json['maritalStatus'],
      profilingProgress: json['profilingProgress']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "fullName": fullName,
      "username": username,
      "roles": roles,
      "locale": locale,
      "phoneNumber": phoneNumber,
      "profilePicture": profilePicture,
      "enabled": enabled,
      "emailVerified": emailVerified,
      "createdAt": createdAt?.toIso8601String(),
      "dateOfBirth": dateOfBirth,
      "gender": gender,
      "maritalStatus": maritalStatus,
    };
  }

  // copyWith allows you to create a modified copy of this instance.
  UserModel copyWith({
    String? profilePicture,
    String? firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? maritalStatus,
  }) {
    return UserModel(
      id: id,
      email: email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      fullName: fullName,
      username: username,
      roles: roles,
      locale: locale,
      phoneNumber: phoneNumber,
      profilePicture: profilePicture ?? this.profilePicture,
      enabled: enabled,
      emailVerified: emailVerified,
      location: location,
      createdAt: createdAt,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      maritalStatus: maritalStatus ?? this.maritalStatus,
    );
  }
}
