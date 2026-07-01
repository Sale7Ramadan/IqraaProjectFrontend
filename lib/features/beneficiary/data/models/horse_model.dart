import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/horse.dart';

class HorseModel extends Horse {
  const HorseModel({
    required super.id,
    required super.name,
    required super.centerId,
    super.responsibleUserId,
    super.responsibleUserName,
    super.centerName,
  });

  factory HorseModel.fromJson(Map<String, dynamic> json) {
    return HorseModel(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      name: json['name']?.toString() ?? '',
      centerId: int.tryParse(json['centerId']?.toString() ?? '') ?? 0,
      responsibleUserId: int.tryParse(
        json['responsibleUserId']?.toString() ?? '',
      ),
      responsibleUserName: json['responsibleUserName']?.toString(),
      centerName: json['centerName']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'centerId': centerId,
      'responsibleUserId': responsibleUserId,
      'responsibleUserName': responsibleUserName,
      'centerName': centerName,
    };
  }
}
