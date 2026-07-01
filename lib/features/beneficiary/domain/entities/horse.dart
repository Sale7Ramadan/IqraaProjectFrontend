import 'package:equatable/equatable.dart';

class Horse extends Equatable {
  const Horse({
    required this.id,
    required this.name,
    required this.centerId,
    this.responsibleUserId,
    this.responsibleUserName,
    this.centerName,
  });

  final int id;
  final String name;
  final int centerId;
  final int? responsibleUserId;
  final String? responsibleUserName;
  final String? centerName;

  @override
  List<Object?> get props => [
    id,
    name,
    centerId,
    responsibleUserId,
    responsibleUserName,
    centerName,
  ];
}
