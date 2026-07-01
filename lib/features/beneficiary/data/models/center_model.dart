import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/center.dart';

class CenterModel extends Center {
  const CenterModel({
    required super.id,
    required super.name,
    required super.location,
  });

  factory CenterModel.fromJson(Map<String, dynamic> json) {
    return CenterModel(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      name: json['name']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'users': null,
      'horses': null,
    };
  }
}
